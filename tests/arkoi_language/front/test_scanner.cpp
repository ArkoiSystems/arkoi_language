#include <string>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/front/scanner.hpp"
#include "arkoi_language/front/token.hpp"

#include "support/analyze.hpp"
#include "support/programs.hpp"
#include "support/report_collector.hpp"

using testing::ElementsAre;
using testing::FieldsAre;
using testing::IsEmpty;
using namespace std::string_literals;
using namespace arkoi;

// Analyzes the literal in a program, so follow-up errors of the parser are included as well
static std::vector<std::string> literal_errors(const std::string& literal) {
    return test::error_codes(test::analyze(test::function_returning("main", literal)));
}

struct ScannedTexts final {
    std::vector<std::string> texts;
    std::vector<std::string> errors;
};

// Scans a source on its own and returns the texts of its text literals, together with the codes of the errors
static ScannedTexts scan_texts(const std::string& source) {
    test::ReportCollector collector;
    pretty_diagnostics::DiagnosticSink diagnostics(collector);
    const auto tokens = front::Scanner(pretty_diagnostics::make_source(source), diagnostics).tokenize();

    std::vector<std::string> texts;
    for (const auto& token : tokens) {
        if (token.type() == front::Token::Type::Text) {
            texts.push_back(token.span().substr());
        }
    }

    return {
        .texts = texts,
        .errors = test::error_codes(collector.reports()),
    };
}

TEST(Scanner, AcceptsSourcesWithoutStatements) {
    for (const auto* source : { "", "\n", "    ", "# comment", "# comment\n" }) {
        EXPECT_THAT(test::error_codes(test::analyze(source)), IsEmpty()) << '"' << source << '"';
    }
}

TEST(Scanner, AcceptsWindowsLineEndings) {
    EXPECT_THAT(test::error_codes(test::analyze("fun main() @s32:\r\n    return 0 # Grüße\r\n")), IsEmpty());
}

TEST(Scanner, AcceptsEscapeSequences) {
    for (const auto* literal : { "'\\n'", "'\\t'", "'\\r'", "'\\0'", "'\\\\'", "'\\''", "'\\\"'" }) {
        EXPECT_THAT(literal_errors(literal), IsEmpty()) << literal;
    }
}

TEST(Scanner, ReportsAnUnknownEscapeSequence) {
    EXPECT_THAT(literal_errors("'\\q'"), ElementsAre("E1004"));
}

TEST(Scanner, ReportsAnUnescapedQuote) {
    EXPECT_THAT(literal_errors("'''"), ElementsAre("E1004"));
}

TEST(Scanner, ReportsAMissingClosingQuote) {
    EXPECT_THAT(literal_errors("'a"), ElementsAre("E1004"));

    // The backslash escapes the closing quote, thus the literal is never closed
    EXPECT_THAT(literal_errors("'\\'"), ElementsAre("E1004"));
}

TEST(Scanner, ReportsAnEmptyCharacterLiteral) {
    EXPECT_THAT(literal_errors("''"), ElementsAre("E1004"));
}

TEST(Scanner, ReportsSeveralCharactersInALiteral) {
    EXPECT_THAT(literal_errors("'ab'"), ElementsAre("E1004"));
    EXPECT_THAT(literal_errors("'\\nn'"), ElementsAre("E1004"));
}

TEST(Scanner, ReportsNonAsciiCharacters) {
    EXPECT_THAT(literal_errors("'ä'"), ElementsAre("E1004"));
}

TEST(Scanner, ContinuesAfterAnInvalidCharacterLiteral) {
    // The rest of the line is still scanned after the malformed literal
    EXPECT_THAT(literal_errors("'ab' + 1"), ElementsAre("E1004"));
}

// Comments, quotes of characters and characters outside of ASCII are part of the text
TEST(Scanner, ScansATextLiteralAsOneToken) {
    const auto [texts, errors] = scan_texts(R"(x = "Grüße # 'a' \" b" + 1)");

    EXPECT_THAT(texts, ElementsAre(R"("Grüße # 'a' \" b")"));
    EXPECT_THAT(errors, IsEmpty());
}

TEST(Scanner, AcceptsTheEscapeSequencesOfTexts) {
    for (const auto* literal : { R"("\n")", R"("\t")", R"("\r")", R"("\\")", R"("\'")", R"("\"")" }) {
        EXPECT_THAT(scan_texts(literal).errors, IsEmpty()) << literal;
    }
}

TEST(Scanner, ReportsEachUnknownEscapeSequenceInAText) {
    EXPECT_THAT(scan_texts(R"("\q")").errors, ElementsAre("E1005"));
    EXPECT_THAT(scan_texts(R"("\q and \x")").errors, ElementsAre("E1005", "E1005"));
}

// C would end the text at the first zero byte, whether it is escaped or written directly
TEST(Scanner, ReportsAZeroByteInAText) {
    EXPECT_THAT(scan_texts(R"("a\0b")").errors, ElementsAre("E1005"));
    EXPECT_THAT(scan_texts("\"a\0b\""s).errors, ElementsAre("E1005"));
}

TEST(Scanner, ReportsAMissingClosingQuoteOfAText) {
    EXPECT_THAT(scan_texts(R"("abc)"), FieldsAre(ElementsAre(R"("abc)"), ElementsAre("E1005")));

    // The backslashes escape the quote or leave the line, thus the literal is never closed
    EXPECT_THAT(scan_texts(R"("abc\")").errors, ElementsAre("E1005"));
    EXPECT_THAT(scan_texts(R"("abc\)").errors, ElementsAre("E1005"));
}

TEST(Scanner, UnescapesATextLiteral) {
    EXPECT_EQ(front::Scanner::unescape_text(R"("a\n\t\"b\" \\ ä")"), "a\n\t\"b\" \\ ä");
    EXPECT_EQ(front::Scanner::unescape_text(R"("")"), "");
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
