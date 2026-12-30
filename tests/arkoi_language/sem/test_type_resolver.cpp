#include <string>
#include <string_view>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "support/analyze.hpp"
#include "support/programs.hpp"

using testing::IsEmpty;
using namespace arkoi;

// A text can be stored, assigned, passed and returned, also between functions of Arkoi
TEST(TypeResolver, AcceptsTextsWhereAPointerToU8IsExpected) {
    const auto* source = R"(extern fun[c] puts(text @*u8) @s32

fun greeting() @*u8:
    return "Hello"

fun show(text @*u8) @s32:
    mut copy @*u8 = text
    copy = "again"
    return puts(copy)

fun main() @s32:
    return show(greeting())
)";

    EXPECT_THAT(test::error_codes(test::analyze(source)), IsEmpty());
}

struct Statement final {
    std::string_view statement;
    std::vector<std::string> errors;
};

static const std::vector<Statement> CONVERSIONS{
    // Only conversions that lose nothing happen by themselves
    { .statement = "x @s16 = @u8(1)", .errors = { } },
    { .statement = "x @s64 = @s8(1)", .errors = { } },
    { .statement = "x @s64 = @u32(1)", .errors = { } },
    { .statement = "x @f32 = @u16(1)", .errors = { } },
    { .statement = "x @f64 = @s32(1)", .errors = { } },
    { .statement = "x @f64 = @f32(1)", .errors = { } },
    { .statement = "x @u8 = true", .errors = { } },
    { .statement = "x @u8 = @s32(1)", .errors = { "E3014" } },
    { .statement = "x @u64 = @s8(1)", .errors = { "E3014" } },
    { .statement = "x @s32 = @u32(1)", .errors = { "E3014" } },
    { .statement = "x @f32 = @s32(1)", .errors = { "E3014" } },
    { .statement = "x @f64 = @s64(1)", .errors = { "E3014" } },
    { .statement = "x @f32 = @f64(1)", .errors = { "E3014" } },
    { .statement = "x @s64 = @f32(1)", .errors = { "E3014" } },
    // Only a condition accepts every number, until conditions are strict
    { .statement = "x @bool = @s32(300)", .errors = { "E3014" } },
    { .statement = "x @bool = @s32(300) and true", .errors = { } },
    // A written conversion can lose a part of the value
    { .statement = "x @u8 = @u8(@s32(456))", .errors = { } },
    { .statement = "x @s32 = @s32(@f64(2.9))", .errors = { } },
    // A calculation has the type of the operand that holds the other one
    { .statement = "x @u16 = @u8(1) + @u16(2)", .errors = { } },
    { .statement = "x @u8 = @u8(1) + @u16(2)", .errors = { "E3014" } },
    // A comparison can also use a larger type than both operands, and compares exactly if there is none
    { .statement = "x @bool = @s32(1) < @u32(2)", .errors = { } },
    { .statement = "x @bool = @f32(1) < @s32(2)", .errors = { } },
    { .statement = "x @bool = @s64(1) < @u64(2)", .errors = { } },
    { .statement = "x @bool = @u64(2) >= @s8(1)", .errors = { } },
    { .statement = "x @bool = @s64(1) < @f64(2)", .errors = { } },
    { .statement = "x @bool = @f32(1) >= @u64(2)", .errors = { } },
};

TEST(TypeResolver, ConvertsOnlyWithoutLossByItself) {
    for (const auto& [statement, errors] : CONVERSIONS) {
        EXPECT_EQ(test::error_codes(test::analyze(test::in_main(statement))), errors) << statement;
    }
}

static const std::vector<Statement> NEGATIONS{
    { .statement = "x @s8 = -@s8(1)", .errors = { } },
    { .statement = "x @f32 = -@f32(1)", .errors = { } },
    { .statement = "x @s32 = -true", .errors = { } },
    { .statement = "x @s16 = -@s16(@u8(1))", .errors = { } },
    { .statement = "x @u8 = +@u8(1)", .errors = { } },
    { .statement = "x @s32 = -@u8(1)", .errors = { "E3016" } },
    { .statement = "x @u64 = -@u64(1)", .errors = { "E3016" } },
    // The hint makes the literal a u8
    { .statement = "x @u8 = -(1)", .errors = { "E3016" } },
};

TEST(TypeResolver, NegatesOnlyTypesWithNegativeValues) {
    for (const auto& [statement, errors] : NEGATIONS) {
        EXPECT_EQ(test::error_codes(test::analyze(test::in_main(statement))), errors) << statement;
    }
}

static const std::vector<Statement> DIVISIONS{
    { .statement = "x @s32 = @s32(7) / 0", .errors = { "E3017" } },
    { .statement = "x @u8 = @u8(7) / 0x0", .errors = { "E3017" } },
    { .statement = "x @s32 = 7 / 0", .errors = { "E3017" } },
    { .statement = "x @s32 = @s32(7) / 1", .errors = { } },
    { .statement = "x @s32 = 0 / @s32(7)", .errors = { } },
    // Floating-point numbers become infinity or NaN instead
    { .statement = "x @f64 = @f64(7) / 0", .errors = { } },
    { .statement = "x @f64 = 0.0 / 0.0", .errors = { } },
};

TEST(TypeResolver, ReportsADivisionByTheLiteralZero) {
    for (const auto& [statement, errors] : DIVISIONS) {
        EXPECT_EQ(test::error_codes(test::analyze(test::in_main(statement))), errors) << statement;
    }
}

static const std::vector<Statement> WRAPPING_CALCULATIONS{
    { .statement = "x @u8 = @u8(200) +% 100", .errors = { } },
    { .statement = "x @s32 = 0 -% @s32(1)", .errors = { } },
    { .statement = "x @u64 = @u64(2) *% 3", .errors = { } },
    { .statement = "x @s32 = true +% 1", .errors = { } },
    // A floating-point number becomes infinite instead
    { .statement = "x @f64 = 1.5 +% 2.0", .errors = { "E3020" } },
    { .statement = "x @f32 = @f32(1) -% 2", .errors = { "E3020" } },
    { .statement = "x @f64 = @f64(1) *% 2", .errors = { "E3020" } },
};

TEST(TypeResolver, WrapsOnlyIntegersAround) {
    for (const auto& [statement, errors] : WRAPPING_CALCULATIONS) {
        EXPECT_EQ(test::error_codes(test::analyze(test::in_main(statement))), errors) << statement;
    }
}

static const std::vector<Statement> INFERENCES{
    // A whole number is an s32 and a number with a point an f64, as the conversions without loss show
    { .statement = "x @auto = 1\n    y @s32 = x", .errors = { } },
    { .statement = "x @auto = 1\n    y @s16 = x", .errors = { "E3014" } },
    { .statement = "x @auto = 1.5\n    y @f64 = x", .errors = { } },
    { .statement = "x @auto = 1.5\n    y @f32 = x", .errors = { "E3014" } },
    // Otherwise the variable takes the type of its value
    { .statement = "x @auto = 'a'\n    y @u8 = x", .errors = { } },
    { .statement = "x @auto = true\n    y @bool = x", .errors = { } },
    { .statement = "x @auto = \"text\"\n    y @*u8 = x", .errors = { } },
    { .statement = "x @auto = @u8(1) + @u16(2)\n    y @u8 = x", .errors = { "E3014" } },
    { .statement = "mut x @auto = 1\n    x = 2", .errors = { } },
    // A whole number that doesn't fit into an s32 needs a type, and is checked as the suggested one afterwards
    { .statement = "x @auto = 5000000000", .errors = { "E3019" } },
    { .statement = "x @auto = 5000000000\n    y @s64 = x", .errors = { "E3019" } },
    { .statement = "x @auto = @s64(5000000000)\n    y @s64 = x", .errors = { } },
    { .statement = "x @bool = 5000000000 == 1", .errors = { "E3019" } },
    { .statement = "x @auto = -9223372036854775809", .errors = { "E3004" } },
};

TEST(TypeResolver, InfersTheTypeOfAutoFromTheValue) {
    for (const auto& [statement, errors] : INFERENCES) {
        EXPECT_EQ(test::error_codes(test::analyze(test::in_main(statement))), errors) << statement;
    }
}

static const std::vector<Statement> LITERALS_NEXT_TO_VARIABLES{
    // A number with a point next to an integer is an f64, as the conversions without loss show
    { .statement = "a @s32 = 3\n    b @auto = a * 1.5\n    c @f64 = b", .errors = { } },
    { .statement = "a @s32 = 3\n    b @auto = a * 1.5\n    c @f32 = b", .errors = { "E3014" } },
    { .statement = "a @u8 = 3\n    b @auto = 0.5 + a\n    c @f64 = b", .errors = { } },
    { .statement = "a @s32 = 3\n    b @auto = a * (1.5 + 2)\n    c @f64 = b", .errors = { } },
    { .statement = "a @s32 = 3\n    b @s32 = a * 1.5", .errors = { "E3014" } },
    // Next to a floating-point number, it takes its type
    { .statement = "a @f32 = 3\n    b @auto = a * 1.5\n    c @f32 = b", .errors = { } },
    // An s64 can lose digits as an f64, but is compared with it exactly
    { .statement = "a @s64 = 3\n    b @auto = a * 1.5", .errors = { "E3015" } },
    { .statement = "a @s64 = 3\n    b @auto = @f64(a) * 1.5", .errors = { } },
    { .statement = "a @s64 = 3\n    b @bool = a < 1.5", .errors = { } },
    // A whole number still takes the type of the other operand
    { .statement = "a @u8 = 200\n    b @auto = a + 300", .errors = { "E3004" } },
};

TEST(TypeResolver, KeepsANumberWithAPointNextToAnIntegerAnF64) {
    for (const auto& [statement, errors] : LITERALS_NEXT_TO_VARIABLES) {
        EXPECT_EQ(test::error_codes(test::analyze(test::in_main(statement))), errors) << statement;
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
