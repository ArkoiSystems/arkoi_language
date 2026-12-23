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
    copy @*u8 = text
    copy = "again"
    return puts(copy)

fun main() @s32:
    return show(greeting())
)";

    EXPECT_THAT(test::error_codes(test::analyze(source)), IsEmpty());
}

struct Conversion final {
    std::string_view statement;
    std::vector<std::string> errors;
};

static const std::vector<Conversion> CONVERSIONS{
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
    // A comparison can also use a larger type than both operands, but not if there is none
    { .statement = "x @bool = @s32(1) < @u32(2)", .errors = { } },
    { .statement = "x @bool = @f32(1) < @s32(2)", .errors = { } },
    { .statement = "x @bool = @s64(1) < @u64(2)", .errors = { "E3015" } },
};

TEST(TypeResolver, ConvertsOnlyWithoutLossByItself) {
    for (const auto& [statement, errors] : CONVERSIONS) {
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
