#include <ostream>
#include <string>
#include <vector>

#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "support/analyze.hpp"
#include "support/programs.hpp"

using namespace arkoi;

struct Mistake final {
    std::string name;
    std::string code;
    std::string source;
    std::string message;
    std::vector<std::string> labels;
};

// GoogleTest only finds this function under the name PrintTo
// NOLINTNEXTLINE(readability-identifier-naming)
static void PrintTo(const Mistake& mistake, std::ostream* os) {
    *os << mistake.source;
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

class ErrorMessage : public testing::TestWithParam<Mistake> { };

TEST_P(ErrorMessage, DescribesTheMistake) {
    const auto& mistake = GetParam();

    const auto reports = test::analyze(mistake.source);
    ASSERT_FALSE(reports.empty());

    // The first error is the actual mistake, where others can follow from it.
    const auto& report = reports.front();
    EXPECT_EQ(report.code(), mistake.code);
    EXPECT_EQ(report.message(), mistake.message);
    EXPECT_EQ(collect_labels(report), mistake.labels);
}

static const std::vector<Mistake> MISTAKES{
    // Scanner
    {
        .name = "Indentation",
        .code = "E1000",
        .source = "fun main() @s32:\n   return 0\n",
        .message = "The indentation is not a multiple of 4 spaces",
        .labels = { "This line is indented by 3 spaces" },
    },
    {
        .name = "IndentationOfOneSpace",
        .code = "E1000",
        .source = "fun main() @s32:\n return 0\n",
        .message = "The indentation is not a multiple of 4 spaces",
        .labels = { "This line is indented by 1 space" },
    },
    {
        .name = "EndOfLineInNumber",
        .code = "E1001",
        .source = test::in_main("x @s32 = 0x"),
        .message = "Unexpected end of the line",
        .labels = { "Expected a hexadecimal digit (0-9, a-f or A-F)" },
    },
    {
        .name = "CharacterInNumber",
        .code = "E1002",
        .source = test::in_main("x @s32 = 0b2"),
        .message = "Unexpected character '2'",
        .labels = { "Expected a binary digit (0 or 1)" },
    },
    {
        .name = "NonAsciiCharacterInNumber",
        .code = "E1002",
        .source = test::in_main("x @s32 = 1_ä"),
        .message = "Unexpected non-ASCII character",
        .labels = { "Expected a digit (0-9)" },
    },
    {
        .name = "CharacterInOctalNumber",
        .code = "E1002",
        .source = test::in_main("x @s32 = 0o8"),
        .message = "Unexpected character '8'",
        .labels = { "Expected an octal digit (0-7)" },
    },
    {
        .name = "MissingExponent",
        .code = "E1001",
        .source = test::in_main("x @f64 = 1e+"),
        .message = "Unexpected end of the line",
        .labels = { "Expected a digit (0-9)" },
    },
    {
        .name = "RepeatedSeparatorInNumber",
        .code = "E1002",
        .source = test::in_main("x @s32 = 1__2"),
        .message = "Unexpected character '_'",
        .labels = { "Expected a digit (0-9)" },
    },
    {
        .name = "UnknownCharacter",
        .code = "E1003",
        .source = test::in_main("x @s32 = 1 $ 2"),
        .message = "Unknown character '$'",
        .labels = { "This character can't be used here" },
    },
    {
        .name = "EmptyCharacterLiteral",
        .code = "E1004",
        .source = test::in_main("x @s32 = ''"),
        .message = "Invalid character literal",
        .labels = { "A character literal can't be empty" },
    },
    {
        .name = "MissingClosingQuote",
        .code = "E1004",
        .source = test::in_main("x @u8 = 'a"),
        .message = "Invalid character literal",
        .labels = { "The closing quote is missing" },
    },
    {
        .name = "UnescapedQuote",
        .code = "E1004",
        .source = test::in_main("x @u8 = '''"),
        .message = "Invalid character literal",
        .labels = { "The quote must be escaped as '\\''" },
    },
    {
        .name = "SeveralCharacters",
        .code = "E1004",
        .source = test::in_main("x @u8 = 'ab'"),
        .message = "Invalid character literal",
        .labels = { "Only a single character is allowed" },
    },
    {
        .name = "UnknownEscapeSequence",
        .code = "E1004",
        .source = test::in_main("x @u8 = '\\q'"),
        .message = "Invalid character literal",
        .labels = { "Unknown escape sequence '\\q'" },
    },
    {
        .name = "NonAsciiCharacterLiteral",
        .code = "E1004",
        .source = test::in_main("x @u8 = 'ä'"),
        .message = "Invalid character literal",
        .labels = { "Only ASCII characters are allowed" },
    },
    {
        .name = "UnknownEscapeSequenceInText",
        .code = "E1005",
        .source = test::in_main(R"(x @*u8 = "\q")"),
        .message = "Invalid text literal",
        .labels = { R"(Unknown escape sequence '\q')" },
    },
    {
        .name = "ZeroByteInText",
        .code = "E1005",
        .source = test::in_main(R"(x @*u8 = "a\0b")"),
        .message = "Invalid text literal",
        .labels = { "A text can't contain a zero byte, as C would end the text there" },
    },
    {
        .name = "UnclosedText",
        .code = "E1005",
        .source = test::in_main(R"(x @*u8 = "abc)"),
        .message = "Invalid text literal",
        .labels = { "The closing quote is missing" },
    },

    // Parser
    {
        .name = "Symbol",
        .code = "E2001",
        .source = "fun main( @s32:\n    return 0\n",
        .message = "Unexpected '@'",
        .labels = { "Expected an identifier" },
    },
    {
        .name = "Keyword",
        .code = "E2001",
        .source = "fun return() @s32:\n    return 0\n",
        .message = "Unexpected 'return'",
        .labels = { "Expected an identifier" },
    },
    {
        .name = "Function",
        .code = "E2001",
        .source = "x = 1\n",
        .message = "Unexpected identifier 'x'",
        .labels = { "Expected 'fun'" },
    },
    {
        .name = "Type",
        .code = "E2001",
        .source = "fun main() @s99:\n    return 0\n",
        .message = "Unexpected identifier 's99'",
        .labels = { "Expected the name of a type" },
    },
    {
        .name = "AutoParameter",
        .code = "E2001",
        .source = "fun f(a @auto) @s32:\n    return 0\n\n" + test::in_main("x @s32 = 0"),
        .message = "Unexpected 'auto'",
        .labels = { "Expected the name of a type" },
    },
    {
        .name = "PointerToAnotherType",
        .code = "E2001",
        .source = test::in_main("x @*s32 = 0"),
        .message = "Unexpected 's32'",
        .labels = { "Expected 'u8'" },
    },
    {
        .name = "ConversionWithoutParentheses",
        .code = "E2001",
        .source = test::function_returning("main", "@s32 5"),
        .message = "Unexpected number '5'",
        .labels = { "Expected '('" },
    },
    {
        .name = "TypeSuffix",
        .code = "E2001",
        .source = test::in_main("x @u8 = 5@u8"),
        .message = "Unexpected '@'",
        .labels = { "Expected the end of the line" },
    },
    {
        .name = "CallingConvention",
        .code = "E2001",
        .source = "fun[pascal] main() @s32:\n    return 0\n",
        .message = "Unexpected identifier 'pascal'",
        .labels = { "Expected the name of a calling convention" },
    },
    {
        .name = "ExternWithoutConvention",
        .code = "E2001",
        .source = "extern fun putchar(c @s32) @s32\n" + test::in_main("x @s32 = 0"),
        .message = "Unexpected identifier 'putchar'",
        .labels = { "Expected the calling convention in brackets" },
    },
    {
        .name = "ExternWithBlock",
        .code = "E2001",
        .source = "extern fun[c] f() @s32:\n    return 0\n\n" + test::in_main("x @s32 = 0"),
        .message = "Unexpected ':'",
        .labels = { "Expected the end of the line" },
    },
    {
        .name = "ClosingBracket",
        .code = "E2001",
        .source = "fun[c main() @s32:\n    return 0\n",
        .message = "Unexpected identifier 'main'",
        .labels = { "Expected ']'" },
    },
    {
        .name = "Statement",
        .code = "E2001",
        .source = test::in_main("5"),
        .message = "Unexpected number '5'",
        .labels = { "Expected a statement" },
    },
    {
        .name = "LoneIdentifier",
        .code = "E2001",
        .source = test::in_main("a"),
        .message = "Unexpected end of the line",
        .labels = { "Expected '(', '=' or '@'" },
    },
    {
        .name = "LoneIdentifierAfterIf",
        .code = "E2001",
        .source = test::in_main("if true: a"),
        .message = "Unexpected end of the line",
        .labels = { "Expected '(', '=' or '@'" },
    },
    {
        .name = "LoneIdentifierAtTheEnd",
        .code = "E2001",
        .source = "fun main() @s32:\n    a",
        .message = "Unexpected end of the line",
        .labels = { "Expected '(', '=' or '@'" },
    },
    {
        .name = "CharacterLiteral",
        .code = "E2001",
        .source = test::in_main("'a'"),
        .message = "Unexpected character literal 'a'",
        .labels = { "Expected a statement" },
    },
    {
        .name = "TextLiteral",
        .code = "E2001",
        .source = test::in_main(R"("a")"),
        .message = R"(Unexpected text literal "a")",
        .labels = { "Expected a statement" },
    },
    {
        .name = "Expression",
        .code = "E2001",
        .source = test::in_main("x @s32 = *"),
        .message = "Unexpected '*'",
        .labels = { "Expected an expression" },
    },
    {
        .name = "EndOfLine",
        .code = "E2001",
        .source = "fun main() @s32\n    return 0\n",
        .message = "Unexpected end of the line",
        .labels = { "Expected ':'" },
    },
    {
        .name = "ExpectedEndOfLine",
        .code = "E2001",
        .source = test::in_main("x @s32 = 1 2"),
        .message = "Unexpected number '2'",
        .labels = { "Expected the end of the line" },
    },
    {
        .name = "MissingBlock",
        .code = "E2001",
        .source = "fun main() @s32:\nreturn 0\n",
        .message = "Unexpected 'return'",
        .labels = { "Expected an indented block" },
    },
    {
        .name = "MissingBlockBeforeTheEndOfTheBlock",
        .code = "E2001",
        .source = "fun main() @s32:\n    if true:\n",
        .message = "Unexpected end of the block",
        .labels = { "Expected an indented block" },
    },
    {
        .name = "MissingBlockAtTheEndOfTheFile",
        .code = "E2001",
        .source = "fun main() @s32:\n",
        .message = "Unexpected end of the file",
        .labels = { "Expected an indented block" },
    },
    {
        .name = "IndentationInsideBlock",
        .code = "E2001",
        .source = "fun main() @s32:\n        return 0\n",
        .message = "Unexpected indentation",
        .labels = { "Expected a statement" },
    },
    {
        .name = "MutableParameter",
        .code = "E2002",
        .source = "fun f(mut a @s32) @s32:\n    return a\n\n" + test::in_main("x @s32 = f(1)"),
        .message = "A parameter can't be mut yet",
        .labels = { "This would make the parameter changeable" },
    },

    // Names and numbers
    {
        .name = "TakenParameter",
        .code = "E3001",
        .source = "fun main(a @s32, a @s32) @s32:\n    return 0\n",
        .message = "The identifier 'a' is already taken",
        .labels = { "This is the first definition", "This is the second definition" },
    },
    {
        .name = "TakenVariable",
        .code = "E3001",
        .source = test::in_main("x @s32 = 1\n    x @s32 = 2"),
        .message = "The identifier 'x' is already taken",
        .labels = { "This is the first definition", "This is the second definition" },
    },
    {
        .name = "TakenFunction",
        .code = "E3001",
        .source = "fun f() @s32:\n    return 1\n\nfun f() @s32:\n    return 2\n",
        .message = "The identifier 'f' is already taken",
        .labels = { "This is the first definition", "This is the second definition" },
    },
    {
        .name = "MissingVariable",
        .code = "E3002",
        .source = test::in_main("x @s32 = y"),
        .message = "The variable 'y' was not found",
        .labels = { "No variable with this name is visible here" },
    },
    {
        .name = "VariableInItsOwnDeclaration",
        .code = "E3002",
        .source = test::in_main("x @s32 = x + 1"),
        .message = "The variable 'x' was not found",
        .labels = { "No variable with this name is visible here" },
    },
    {
        .name = "MissingFunction",
        .code = "E3002",
        .source = test::in_main("x @s32 = f()"),
        .message = "The function 'f' was not found",
        .labels = { "No function with this name is visible here" },
    },
    {
        .name = "TooLargeInteger",
        .code = "E3003",
        .source = test::in_main("x @u64 = 99999999999999999999"),
        .message = "The numeric literal '99999999999999999999' is out of range",
        .labels = { "Integer literals are limited to 64 bits" },
    },
    {
        .name = "TooLargeFloat",
        .code = "E3003",
        .source = test::in_main("x @f64 = 1e99999"),
        .message = "The numeric literal '1e99999' is out of range",
        .labels = { "This value is too large or too small for a floating-point literal" },
    },
    {
        .name = "NotRepresentable",
        .code = "E3004",
        .source = test::in_main("x @u8 = 256"),
        .message = "The numeric literal '256' can't be represented as @u8",
        .labels = { "This value is outside the range of @u8" },
    },
    {
        .name = "FloatAsInteger",
        .code = "E3004",
        .source = test::in_main("x @s32 = 1.5"),
        .message = "The numeric literal '1.5' can't be represented as @s32",
        .labels = { "Floating-point literals can't be used as integers" },
    },
    {
        .name = "TooManyArguments",
        .code = "E3005",
        .source = "fun f(a @s32) @s32:\n    return a\n\n" + test::in_main("x @s32 = f(1, 2)"),
        .message = "Wrong number of arguments for the function 'f'",
        .labels = { "Expected 1 argument, but got 2" },
    },
    {
        .name = "TooFewArguments",
        .code = "E3005",
        .source = "fun f(a @s32, b @s32) @s32:\n    return a\n\n" + test::in_main("x @s32 = f(1)"),
        .message = "Wrong number of arguments for the function 'f'",
        .labels = { "Expected 2 arguments, but got 1" },
    },
    {
        .name = "MainWithParameters",
        .code = "E3006",
        .source = "fun main(a @s32, b @s32) @s32:\n    return 0\n",
        .message = "The function 'main' can't have parameters",
        .labels = { "Nothing is passed to 'main' when the program starts" },
    },
    {
        .name = "MainWithFloat",
        .code = "E3007",
        .source = "fun main() @f64:\n    return 0.5\n",
        .message = "The function 'main' must return an integer",
        .labels = { "Expected an integer type, but got @f64" },
    },
    {
        .name = "MainWithBoolean",
        .code = "E3007",
        .source = "fun main() @bool:\n    return true\n",
        .message = "The function 'main' must return an integer",
        .labels = { "Expected an integer type, but got @bool" },
    },
    {
        .name = "MainWithArkoiConvention",
        .code = "E3009",
        .source = "fun[arkoi] main() @s32:\n    return 0\n",
        .message = "The function 'main' must use the calling convention c",
        .labels = { "Expected c, but got arkoi" },
    },
    {
        .name = "CFunctionNamedStart",
        .code = "E3010",
        .source = "fun[c] _start() @s32:\n    return 0\n\n" + test::in_main("x @s32 = 0"),
        .message = "The name '_start' is reserved for the compiler",
        .labels = { "A function of C can't have this name" },
    },
    {
        .name = "CFunctionWithArkoiPrefix",
        .code = "E3010",
        .source = "fun[c] arkoi_add() @s32:\n    return 0\n\n" + test::in_main("x @s32 = 0"),
        .message = "The name 'arkoi_add' is reserved for the compiler",
        .labels = { "A function of C can't have this name" },
    },
    {
        .name = "ExternMain",
        .code = "E3011",
        .source = "extern fun[c] main() @s32\n",
        .message = "The function 'main' can't be extern",
        .labels = { "This declares it without a block" },
    },
    {
        .name = "TextAsNumber",
        .code = "E3012",
        .source = test::in_main(R"(x @s32 = "a")"),
        .message = "The type @*u8 can't be converted to @s32",
        .labels = { "Expected @s32, but got @*u8" },
    },
    {
        .name = "NumberAsText",
        .code = "E3012",
        .source = test::in_main("x @*u8 = 0"),
        .message = "The type @s32 can't be converted to @*u8",
        .labels = { "Expected @*u8, but got @s32" },
    },
    {
        .name = "NumberCastToText",
        .code = "E3012",
        .source = test::in_main("x @*u8 = @*u8(0)"),
        .message = "The type @s32 can't be converted to @*u8",
        .labels = { "Expected @*u8, but got @s32" },
    },
    {
        .name = "TextAsCondition",
        .code = "E3012",
        .source = test::in_main(R"(while "a": x @s32 = 0)"),
        .message = "The type @*u8 can't be converted to @bool",
        .labels = { "Expected @bool, but got @*u8" },
    },
    {
        .name = "TextInArithmetic",
        .code = "E3013",
        .source = test::in_main(R"(x @s32 = "a" + 1)"),
        .message = "An operator can't be used on @*u8",
        .labels = { "This has the type @*u8" },
    },
    {
        .name = "TextInComparison",
        .code = "E3013",
        .source = test::in_main(R"(x @bool = 1 == "a")"),
        .message = "An operator can't be used on @*u8",
        .labels = { "This has the type @*u8" },
    },
    {
        .name = "NegatedText",
        .code = "E3013",
        .source = test::in_main(R"(x @s32 = -"a")"),
        .message = "An operator can't be used on @*u8",
        .labels = { "This has the type @*u8" },
    },
    {
        .name = "TextWithNot",
        .code = "E3012",
        .source = test::in_main(R"(x @bool = not "a")"),
        .message = "The type @*u8 can't be converted to @bool",
        .labels = { "Expected @bool, but got @*u8" },
    },
    {
        .name = "LossyConversion",
        .code = "E3014",
        .source = test::in_main("x @u8 = @s32(1)"),
        .message = "The type @s32 can lose its value as @u8",
        .labels = { "Expected @u8, but got @s32" },
    },
    {
        .name = "IncompatibleOperands",
        .code = "E3015",
        .source = test::in_main("x @s64 = @s32(1) + @u32(2)"),
        .message = "The types @s32 and @u32 have no common type",
        .labels = { "This has the type @s32", "This has the type @u32" },
    },
    {
        .name = "UnsignedNegation",
        .code = "E3016",
        .source = test::in_main("x @s32 = -@u8(1)"),
        .message = "The type @u8 can't be negated, as it has no negative values",
        .labels = { "This has the type @u8" },
    },
    {
        .name = "DivisionByZero",
        .code = "E3017",
        .source = test::in_main("x @s32 = @s32(7) / 0"),
        .message = "Division by zero",
        .labels = { "This divisor is always 0" },
    },
    {
        .name = "FloatingWrapAround",
        .code = "E3020",
        .source = test::in_main("x @f64 = 1.5 +% 2.0"),
        .message = "Only integers can wrap around",
        .labels = { "This calculates with @f64" },
    },
    {
        .name = "ChangedVariable",
        .code = "E3018",
        .source = test::in_main("x @s32 = 1\n    x = 2"),
        .message = "The variable 'x' can't be changed, as it isn't mut",
        .labels = { "This declares it without mut", "This changes it" },
    },
    {
        .name = "ChangedParameter",
        .code = "E3018",
        .source = "fun f(a @s32) @s32:\n    a = 2\n    return a\n\n" + test::in_main("x @s32 = f(1)"),
        .message = "The variable 'a' can't be changed, as it isn't mut",
        .labels = { "This declares it without mut", "This changes it" },
    },
    {
        .name = "NumericLiteralNeedsType",
        .code = "E3019",
        .source = test::in_main("x @auto = 5000000000"),
        .message = "The numeric literal '5000000000' needs a type",
        .labels = { "This doesn't fit into @s32" },
    },
    {
        .name = "MissingReturn",
        .code = "E3008",
        .source = "fun f(a @s32) @s32:\n    b @s32 = a\n\n" + test::in_main("x @s32 = f(1)"),
        .message = "The function 'f' doesn't always return a value",
        .labels = { "Every path must return a value of the type @s32" },
    },
    {
        .name = "MissingReturnWithoutElse",
        .code = "E3008",
        .source = "fun f(a @s32) @s32:\n    if a < 0:\n        return 1\n\n" + test::in_main("x @s32 = f(1)"),
        .message = "The function 'f' doesn't always return a value",
        .labels = { "Every path must return a value of the type @s32" },
    },
    {
        .name = "MissingReturnInBranch",
        .code = "E3008",
        .source = "fun f(a @s32) @s32:\n    if a < 0:\n        b @s32 = a\n    else:\n        return 1\n\n" +
            test::in_main("x @s32 = f(1)"),
        .message = "The function 'f' doesn't always return a value",
        .labels = { "Every path must return a value of the type @s32" },
    },
    {
        .name = "MissingReturnInElse",
        .code = "E3008",
        .source = "fun f(a @s32) @s32:\n    if a < 0:\n        return 1\n    else if a < 1:\n        return 2\n    "
                  "else:\n        b @s32 = a\n\n" +
            test::in_main("x @s32 = f(1)"),
        .message = "The function 'f' doesn't always return a value",
        .labels = { "Every path must return a value of the type @s32" },
    },
    {
        .name = "MissingReturnAfterLoop",
        .code = "E3008",
        .source = "fun f(a @s32) @s32:\n    while a < 0:\n        return 1\n\n" + test::in_main("x @s32 = f(1)"),
        .message = "The function 'f' doesn't always return a value",
        .labels = { "Every path must return a value of the type @s32" },
    },
};

INSTANTIATE_TEST_SUITE_P(Mistakes, ErrorMessage, testing::ValuesIn(MISTAKES), [](const auto& mistake) {
    return mistake.param.name;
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
