#include <format>
#include <ostream>
#include <string>
#include <tuple>
#include <vector>

#include "gtest/gtest.h"

#include "arkoi_language/x86_64/generator.hpp"

#include "support/command_line.hpp"
#include "support/programs.hpp"

using namespace arkoi;

// Converts its parameter, so the optimizer can't see the value
static std::string converting_function(const std::string& from, const std::string& to) {
    return std::format("fun convert(value @{0}) @{1}:\n    return @{1}(value)\n", from, to);
}

// Where a program stops that starts with the converting function from @s32 to @u8
static constexpr auto STOP_MESSAGE = "main.ark:2:12: The value doesn't fit into @u8\n";

struct ConversionLimit final {
    std::string name;
    std::string from;
    std::string to;
    std::string value;
    bool stops;
};

// GoogleTest only finds this function under the name PrintTo
// NOLINTNEXTLINE(readability-identifier-naming)
static void PrintTo(const ConversionLimit& conversion, std::ostream* os) {
    *os << std::format("@{}({}) from @{}", conversion.to, conversion.value, conversion.from);
}

// The values right at the limits of each kind of written conversion
static const std::vector<ConversionLimit> CONVERSIONS{
    { .name = "S32ToU8BelowZero", .from = "s32", .to = "u8", .value = "-1", .stops = true },
    { .name = "S32ToU8Zero", .from = "s32", .to = "u8", .value = "0", .stops = false },
    { .name = "S32ToU8Maximum", .from = "s32", .to = "u8", .value = "255", .stops = false },
    { .name = "S32ToU8AboveMaximum", .from = "s32", .to = "u8", .value = "256", .stops = true },
    { .name = "U32ToS32Maximum", .from = "u32", .to = "s32", .value = "2147483647", .stops = false },
    { .name = "U32ToS32AboveMaximum", .from = "u32", .to = "s32", .value = "2147483648", .stops = true },
    { .name = "S32ToU32BelowZero", .from = "s32", .to = "u32", .value = "-1", .stops = true },
    { .name = "S64ToS8Minimum", .from = "s64", .to = "s8", .value = "-128", .stops = false },
    { .name = "S64ToS8BelowMinimum", .from = "s64", .to = "s8", .value = "-129", .stops = true },
    { .name = "S64ToS8Maximum", .from = "s64", .to = "s8", .value = "127", .stops = false },
    { .name = "S64ToS8AboveMaximum", .from = "s64", .to = "s8", .value = "128", .stops = true },
    { .name = "U64ToS64Maximum", .from = "u64", .to = "s64", .value = "9223372036854775807", .stops = false },
    { .name = "U64ToS64AboveMaximum", .from = "u64", .to = "s64", .value = "9223372036854775808", .stops = true },
    { .name = "S64ToU64BelowZero", .from = "s64", .to = "u64", .value = "-1", .stops = true },
    { .name = "U16ToS8Maximum", .from = "u16", .to = "s8", .value = "127", .stops = false },
    { .name = "U16ToS8AboveMaximum", .from = "u16", .to = "s8", .value = "128", .stops = true },
    { .name = "F64ToS32FractionBelowLimit", .from = "f64", .to = "s32", .value = "2147483647.9", .stops = false },
    { .name = "F64ToS32Limit", .from = "f64", .to = "s32", .value = "2147483648.0", .stops = true },
    { .name = "F64ToS32FractionAboveMinimum", .from = "f64", .to = "s32", .value = "-2147483648.9", .stops = false },
    { .name = "F64ToS32BelowMinimum", .from = "f64", .to = "s32", .value = "-2147483649.0", .stops = true },
    { .name = "F64ToS32NaN", .from = "f64", .to = "s32", .value = "0.0/0.0", .stops = true },
    { .name = "F32ToS32Minimum", .from = "f32", .to = "s32", .value = "-2147483648.0", .stops = false },
    { .name = "F32ToS32Limit", .from = "f32", .to = "s32", .value = "2147483648.0", .stops = true },
    { .name = "F64ToU8FractionAboveMinusOne", .from = "f64", .to = "u8", .value = "-0.9", .stops = false },
    { .name = "F64ToU8MinusOne", .from = "f64", .to = "u8", .value = "-1.0", .stops = true },
    { .name = "F64ToU8FractionBelowLimit", .from = "f64", .to = "u8", .value = "255.9", .stops = false },
    { .name = "F64ToU8Limit", .from = "f64", .to = "u8", .value = "256.0", .stops = true },
    { .name = "F64ToU64Largest", .from = "f64", .to = "u64", .value = "18446744073709549568.0", .stops = false },
    { .name = "F64ToU64Limit", .from = "f64", .to = "u64", .value = "18446744073709551616.0", .stops = true },
    { .name = "F64ToS64Minimum", .from = "f64", .to = "s64", .value = "-9223372036854775808.0", .stops = false },
    { .name = "F64ToS64Limit", .from = "f64", .to = "s64", .value = "9223372036854775808.0", .stops = true },
    { .name = "F64ToF32Largest", .from = "f64", .to = "f32", .value = "3.4e38", .stops = false },
    { .name = "F64ToF32AboveLargest", .from = "f64", .to = "f32", .value = "3.5e38", .stops = true },
    { .name = "F64ToF32BelowLowest", .from = "f64", .to = "f32", .value = "-3.5e38", .stops = true },
    { .name = "F64ToF32Infinity", .from = "f64", .to = "f32", .value = "1.0/0.0", .stops = false },
    { .name = "F64ToF32NaN", .from = "f64", .to = "f32", .value = "0.0/0.0", .stops = false },
};

static std::string converting_program(const ConversionLimit& conversion) {
    return converting_function(conversion.from, conversion.to) +
        test::in_main(std::format("result @{} = convert({})", conversion.to, conversion.value));
}

class ConversionRange : public test::CommandLineTest, public testing::WithParamInterface<ConversionLimit> { };

TEST_P(ConversionRange, StopsOnlyIfTheValueDoesntFit) {
    const auto& conversion = GetParam();
    write("main.ark", converting_program(conversion));

    const auto expected = conversion.stops ? x86_64::STOP_EXIT_CODE : 0;
    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("main.ark {} --run", level)), expected) << level << "\n" << read("output");
    }
}

INSTANTIATE_TEST_SUITE_P(Limits, ConversionRange, testing::ValuesIn(CONVERSIONS), [](const auto& conversion) {
    return conversion.param.name;
});

// A calculation that can overflow, and the name of its result in the message
struct Calculation final {
    std::string expression;
    std::string result;
};

// The operands of a calculation, right at the limits of their type
struct OperandLimit final {
    std::string name;
    std::string type;
    std::string a;
    std::string b{ "0" };
    bool stops;
};

// GoogleTest only finds these functions under the name PrintTo
// NOLINTNEXTLINE(readability-identifier-naming)
static void PrintTo(const Calculation& calculation, std::ostream* os) {
    *os << calculation.expression;
}

// NOLINTNEXTLINE(readability-identifier-naming)
static void PrintTo(const OperandLimit& limit, std::ostream* os) {
    *os << std::format("a = {} and b = {} as @{}", limit.a, limit.b, limit.type);
}

static const std::vector<OperandLimit> SUMS{
    { .name = "U8Maximum", .type = "u8", .a = "254", .b = "1", .stops = false },
    { .name = "U8AboveMaximum", .type = "u8", .a = "255", .b = "1", .stops = true },
    { .name = "S8AboveMaximum", .type = "s8", .a = "127", .b = "1", .stops = true },
    { .name = "S8BelowMinimum", .type = "s8", .a = "-128", .b = "-1", .stops = true },
    { .name = "S8Opposites", .type = "s8", .a = "-128", .b = "127", .stops = false },
    { .name = "U16AboveMaximum", .type = "u16", .a = "65535", .b = "1", .stops = true },
    { .name = "S16AboveMaximum", .type = "s16", .a = "32767", .b = "1", .stops = true },
    { .name = "U32AboveMaximum", .type = "u32", .a = "4294967295", .b = "1", .stops = true },
    { .name = "S32AboveMaximum", .type = "s32", .a = "2147483647", .b = "1", .stops = true },
    { .name = "U64AboveMaximum", .type = "u64", .a = "18446744073709551615", .b = "1", .stops = true },
    { .name = "S64BelowMinimum", .type = "s64", .a = "-9223372036854775808", .b = "-1", .stops = true },
};

static const std::vector<OperandLimit> DIFFERENCES{
    { .name = "U8Zero", .type = "u8", .a = "1", .b = "1", .stops = false },
    { .name = "U8BelowZero", .type = "u8", .a = "0", .b = "1", .stops = true },
    { .name = "S8BelowMinimum", .type = "s8", .a = "-128", .b = "1", .stops = true },
    { .name = "S8AboveMaximum", .type = "s8", .a = "127", .b = "-1", .stops = true },
    { .name = "U64BelowZero", .type = "u64", .a = "0", .b = "1", .stops = true },
    { .name = "S64AboveMaximum", .type = "s64", .a = "9223372036854775807", .b = "-1", .stops = true },
};

// The products that fit at the unsigned limits are too large for the signed type of the same width
static const std::vector<OperandLimit> PRODUCTS{
    { .name = "U8Maximum", .type = "u8", .a = "15", .b = "17", .stops = false },
    { .name = "U8AboveMaximum", .type = "u8", .a = "16", .b = "16", .stops = true },
    { .name = "S8Minimum", .type = "s8", .a = "-8", .b = "16", .stops = false },
    { .name = "S8AboveMaximum", .type = "s8", .a = "8", .b = "16", .stops = true },
    { .name = "S8NegatedMinimum", .type = "s8", .a = "-128", .b = "-1", .stops = true },
    { .name = "U16AboveMaximum", .type = "u16", .a = "256", .b = "256", .stops = true },
    { .name = "S16Minimum", .type = "s16", .a = "-128", .b = "256", .stops = false },
    { .name = "S16AboveMaximum", .type = "s16", .a = "128", .b = "256", .stops = true },
    { .name = "U32Maximum", .type = "u32", .a = "65535", .b = "65537", .stops = false },
    { .name = "U32AboveMaximum", .type = "u32", .a = "65536", .b = "65536", .stops = true },
    { .name = "S32Minimum", .type = "s32", .a = "-65536", .b = "32768", .stops = false },
    { .name = "S32AboveMaximum", .type = "s32", .a = "65536", .b = "32768", .stops = true },
    { .name = "U64Maximum", .type = "u64", .a = "4294967295", .b = "4294967297", .stops = false },
    { .name = "U64AboveMaximum", .type = "u64", .a = "4294967296", .b = "4294967296", .stops = true },
    { .name = "S64Minimum", .type = "s64", .a = "-4294967296", .b = "2147483648", .stops = false },
    { .name = "S64NegatedMinimum", .type = "s64", .a = "-9223372036854775808", .b = "-1", .stops = true },
};

// Only the smallest value divided by -1 doesn't fit, so both are also tested on their own
static const std::vector<OperandLimit> QUOTIENTS{
    { .name = "S8NegatedMinimum", .type = "s8", .a = "-128", .b = "-1", .stops = true },
    { .name = "S8MinimumByOne", .type = "s8", .a = "-128", .b = "1", .stops = false },
    { .name = "S8MaximumByMinusOne", .type = "s8", .a = "127", .b = "-1", .stops = false },
    { .name = "S16NegatedMinimum", .type = "s16", .a = "-32768", .b = "-1", .stops = true },
    { .name = "S32NegatedMinimum", .type = "s32", .a = "-2147483648", .b = "-1", .stops = true },
    { .name = "S32MinimumByMinusTwo", .type = "s32", .a = "-2147483648", .b = "-2", .stops = false },
    { .name = "S64NegatedMinimum", .type = "s64", .a = "-9223372036854775808", .b = "-1", .stops = true },
    { .name = "S64MinimumByTwo", .type = "s64", .a = "-9223372036854775808", .b = "2", .stops = false },
    { .name = "U64Maximum", .type = "u64", .a = "18446744073709551615", .b = "1", .stops = false },
};

static const std::vector<OperandLimit> NEGATIONS{
    { .name = "S8Minimum", .type = "s8", .a = "-128", .stops = true },
    { .name = "S32Maximum", .type = "s32", .a = "2147483647", .stops = false },
    { .name = "S32Minimum", .type = "s32", .a = "-2147483648", .stops = true },
    { .name = "S64Minimum", .type = "s64", .a = "-9223372036854775808", .stops = true },
};

// Calculates in a function, so the optimizer can't see the operands
static std::string calculating_program(const Calculation& calculation, const OperandLimit& limit) {
    const auto calculate =
        std::format("fun calculate(a @{0}, b @{0}) @{0}:\n    return {1}\n", limit.type, calculation.expression);
    return calculate + test::in_main(std::format("result @{} = calculate({}, {})", limit.type, limit.a, limit.b));
}

class CalculationRange :
    public test::CommandLineTest,
    public testing::WithParamInterface<std::tuple<Calculation, OperandLimit>> { };

TEST_P(CalculationRange, StopsOnlyIfTheResultDoesntFit) {
    const auto& [calculation, limit] = GetParam();
    write("main.ark", calculating_program(calculation, limit));

    const auto expected = limit.stops ? x86_64::STOP_EXIT_CODE : 0;
    const auto message = limit.stops
        ? std::format("main.ark:2:12: The {} doesn't fit into @{}\n", calculation.result, limit.type)
        : std::string{ };
    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("main.ark {} --run", level)), expected) << level << "\n" << read("output");
        EXPECT_EQ(read("output"), message) << level;
    }
}

static std::string limit_name(const testing::TestParamInfo<CalculationRange::ParamType>& info) {
    return std::get<OperandLimit>(info.param).name;
}

INSTANTIATE_TEST_SUITE_P(Sums,
                         CalculationRange,
                         testing::Combine(testing::Values(Calculation{ .expression = "a + b", .result = "sum" }),
                                          testing::ValuesIn(SUMS)),
                         limit_name);

INSTANTIATE_TEST_SUITE_P(Differences,
                         CalculationRange,
                         testing::Combine(testing::Values(Calculation{ .expression = "a - b", .result = "difference" }),
                                          testing::ValuesIn(DIFFERENCES)),
                         limit_name);

INSTANTIATE_TEST_SUITE_P(Products,
                         CalculationRange,
                         testing::Combine(testing::Values(Calculation{ .expression = "a * b", .result = "product" }),
                                          testing::ValuesIn(PRODUCTS)),
                         limit_name);

INSTANTIATE_TEST_SUITE_P(Quotients,
                         CalculationRange,
                         testing::Combine(testing::Values(Calculation{ .expression = "a / b", .result = "quotient" }),
                                          testing::ValuesIn(QUOTIENTS)),
                         limit_name);

INSTANTIATE_TEST_SUITE_P(Negations,
                         CalculationRange,
                         testing::Combine(testing::Values(Calculation{ .expression = "-a", .result = "negated value" }),
                                          testing::ValuesIn(NEGATIONS)),
                         limit_name);

// A floating-point number divided by zero becomes infinity or NaN instead
static const std::vector<std::string> INTEGER_TYPES{ "u8", "s8", "u16", "s16", "u32", "s32", "u64", "s64" };

class DivisionByZero : public test::CommandLineTest, public testing::WithParamInterface<std::string> { };

TEST_P(DivisionByZero, StopsTheProgram) {
    const OperandLimit limit{ .name = "", .type = GetParam(), .a = "1", .b = "0", .stops = true };
    write("main.ark", calculating_program(Calculation{ .expression = "a / b", .result = "quotient" }, limit));

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("main.ark {} --run", level)), x86_64::STOP_EXIT_CODE) << level;
        EXPECT_EQ(read("output"), "main.ark:2:12: Division by zero\n") << level;
    }
}

INSTANTIATE_TEST_SUITE_P(Types, DivisionByZero, testing::ValuesIn(INTEGER_TYPES), [](const auto& type) {
    return type.param;
});

class Stop : public test::CommandLineTest { };

// C buffers its output if it doesn't go to a terminal, which a stop must not lose
TEST_F(Stop, WritesWhereTheProgramStoppedAfterTheOutputOfC) {
    write("main.ark",
          converting_function("s32", "u8") +
              "extern fun[c] puts(text @*u8) @s32\n\nfun main() @s32:\n    puts(\"before\")\n"
              "    return @s32(convert(300))\n");

    for (const std::string level : { "-O0", "-O1" }) {
        ASSERT_EQ(compile(std::format("main.ark {} --output program", level)), 0) << read("output");

        // The inner shell keeps the errors apart from the output, which the test reads separately
        EXPECT_EQ(run("sh -c './program 2> errors'"), x86_64::STOP_EXIT_CODE) << level;
        EXPECT_EQ(read("output"), "before\n") << level;
        EXPECT_EQ(read("errors"), STOP_MESSAGE) << level;
    }
}

TEST_F(Stop, StopsWithoutLibc) {
    write("main.ark", converting_function("s32", "u8") + test::function_returning("main", "@s32(convert(300))"));

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("main.ark {} --no-libc --run", level)), x86_64::STOP_EXIT_CODE) << level;
        EXPECT_EQ(read("output"), STOP_MESSAGE) << level;
    }
}

//==============================================================================
// BSD 3-Clause License
//
// Copyright (c) 2025, Timo Behrend
//
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// 1. Redistributions of source code must retain the above copyright notice, this
//    list of conditions and the following disclaimer.
//
// 2. Redistributions in binary form must reproduce the above copyright notice,
//    this list of conditions and the following disclaimer in the documentation
//    and/or other materials provided with the distribution.
//
// 3. Neither the name of the copyright holder nor the names of its
//    contributors may be used to endorse or promote products derived from
//    this software without specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
// IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
// DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
// FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
// DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
// SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
// CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
// OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
// OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//==============================================================================
