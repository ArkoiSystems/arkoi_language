#include <format>
#include <ostream>
#include <string>
#include <vector>

#include "gtest/gtest.h"

#include "../../support/analyze.hpp"

struct Example {
    std::string name;
    std::string code;
    std::string source;
    std::string message;
    std::vector<std::string> labels;
};

static std::ostream& operator<<(std::ostream& os, const Example& example) {
    return os << example.source;
}

static std::vector<std::string> collect_labels(const pretty_diagnostics::Report& report) {
    std::vector<std::string> labels;
    for (const auto& file_group : report.file_groups()) {
        for (const auto& [_, line_group] : file_group.line_groups()) {
            for (const auto& label : line_group.labels()) {
                labels.push_back(label.text());
            }
        }
    }

    return labels;
}

class ErrorMessages : public testing::TestWithParam<Example> { };

TEST_P(ErrorMessages, DescribesTheMistake) {
    const auto& example = GetParam();

    const auto reports = analyze(example.source);
    ASSERT_FALSE(reports.empty());

    // The first error is the actual mistake, where others can follow from it.
    const auto& report = reports.front();
    EXPECT_EQ(report.code(), example.code);
    EXPECT_EQ(report.message(), example.message);
    EXPECT_EQ(collect_labels(report), example.labels);
}

static std::string in_main(const std::string& statement) {
    return std::format("fun main() @s32:\n    {}\n    return 0\n", statement);
}

static const std::vector<Example> EXAMPLES{
    // Scanner
    {
        "Indentation",
        "E1000",
        "fun main() @s32:\n   return 0\n",
        "The indentation is not a multiple of 4 spaces",
        { "This line is indented by 3 spaces" },
    },
    {
        "IndentationOfOneSpace",
        "E1000",
        "fun main() @s32:\n return 0\n",
        "The indentation is not a multiple of 4 spaces",
        { "This line is indented by 1 space" },
    },
    {
        "EndOfLineInNumber",
        "E1001",
        in_main("x @s32 = 0x"),
        "Unexpected end of the line",
        { "Expected a hexadecimal digit (0-9, a-f or A-F)" },
    },
    {
        "CharacterInNumber",
        "E1002",
        in_main("x @s32 = 0b2"),
        "Unexpected character '2'",
        { "Expected a binary digit (0 or 1)" },
    },
    {
        "NonAsciiCharacterInNumber",
        "E1002",
        in_main("x @s32 = 1_ä"),
        "Unexpected non-ASCII character",
        { "Expected a digit (0-9)" },
    },
    {
        "UnknownCharacter",
        "E1003",
        in_main("x @s32 = 1 $ 2"),
        "Unknown character '$'",
        { "This character can't be used here" },
    },
    {
        "EmptyCharacterLiteral",
        "E1004",
        in_main("x @s32 = ''"),
        "Invalid character literal",
        { "A character literal can't be empty" },
    },

    // Parser
    {
        "Symbol",
        "E2001",
        "fun main( @s32:\n    return 0\n",
        "Unexpected '@'",
        { "Expected an identifier" },
    },
    {
        "Keyword",
        "E2001",
        "fun return() @s32:\n    return 0\n",
        "Unexpected 'return'",
        { "Expected an identifier" },
    },
    {
        "Function",
        "E2001",
        "x = 1\n",
        "Unexpected identifier 'x'",
        { "Expected 'fun'" },
    },
    {
        "Type",
        "E2001",
        "fun main() @s99:\n    return 0\n",
        "Unexpected identifier 's99'",
        { "Expected the name of a type" },
    },
    {
        "Statement",
        "E2001",
        in_main("5"),
        "Unexpected number '5'",
        { "Expected a statement" },
    },
    {
        "CharacterLiteral",
        "E2001",
        in_main("'a'"),
        "Unexpected character literal 'a'",
        { "Expected a statement" },
    },
    {
        "Expression",
        "E2001",
        in_main("x @s32 = *"),
        "Unexpected '*'",
        { "Expected an expression" },
    },
    {
        "EndOfLine",
        "E2001",
        "fun main() @s32\n    return 0\n",
        "Unexpected end of the line",
        { "Expected ':'" },
    },
    {
        "ExpectedEndOfLine",
        "E2001",
        in_main("x @s32 = 1 2"),
        "Unexpected number '2'",
        { "Expected the end of the line" },
    },
    {
        "MissingBlock",
        "E2001",
        "fun main() @s32:\nreturn 0\n",
        "Unexpected 'return'",
        { "Expected an indented block" },
    },
    {
        "IndentationInsideBlock",
        "E2001",
        "fun main() @s32:\n        return 0\n",
        "Unexpected indentation",
        { "Expected a statement" },
    },

    // Names and numbers
    {
        "TakenIdentifier",
        "E3001",
        "fun main(a @s32, a @s32) @s32:\n    return 0\n",
        "The identifier 'a' is already taken",
        { "This is the first definition", "This is the second definition" },
    },
    {
        "MissingVariable",
        "E3002",
        in_main("x @s32 = y"),
        "The variable 'y' was not found",
        { "No variable with this name is visible here" },
    },
    {
        "MissingFunction",
        "E3002",
        in_main("x @s32 = f()"),
        "The function 'f' was not found",
        { "No function with this name is visible here" },
    },
    {
        "TooLargeInteger",
        "E3003",
        in_main("x @u64 = 99999999999999999999"),
        "The numeric literal '99999999999999999999' is out of range",
        { "Integer literals are limited to 64 bits" },
    },
    {
        "TooLargeFloat",
        "E3003",
        in_main("x @f64 = 1e99999"),
        "The numeric literal '1e99999' is out of range",
        { "This value is too large or too small for a floating-point literal" },
    },
    {
        "NotRepresentable",
        "E3004",
        in_main("x @u8 = 256"),
        "The numeric literal '256' can't be represented as @u8",
        { "This value is outside the range of @u8" },
    },
    {
        "FloatAsInteger",
        "E3004",
        in_main("x @s32 = 1.5"),
        "The numeric literal '1.5' can't be represented as @s32",
        { "Floating-point literals can't be used as integers" },
    },
    {
        "TooManyArguments",
        "E3005",
        "fun f(a @s32) @s32:\n    return a\n\n" + in_main("x @s32 = f(1, 2)"),
        "Wrong number of arguments for the function 'f'",
        { "Expected 1 argument, but got 2" },
    },
    {
        "TooFewArguments",
        "E3005",
        "fun f(a @s32, b @s32) @s32:\n    return a\n\n" + in_main("x @s32 = f(1)"),
        "Wrong number of arguments for the function 'f'",
        { "Expected 2 arguments, but got 1" },
    },
};

INSTANTIATE_TEST_SUITE_P(Examples, ErrorMessages, testing::ValuesIn(EXAMPLES), [](const auto& example) {
    return example.param.name;
});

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
