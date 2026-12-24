#include <format>
#include <ostream>
#include <string>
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
