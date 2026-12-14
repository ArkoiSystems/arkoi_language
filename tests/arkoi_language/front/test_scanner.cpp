#include <memory>
#include <string>
#include <tuple>
#include <vector>

#include "gtest/gtest.h"

#include "arkoi_language/front/parser.hpp"
#include "arkoi_language/front/scanner.hpp"

using namespace arkoi;

// Scans and parses the literal, so follow-up errors of the parser are included as well
static std::vector<std::string> literal_errors(const std::string& literal) {
    const auto code = "fun main() @s32:\n    return " + literal + "\n";
    const auto source = std::make_shared<pretty_diagnostics::StringSource>(code);

    auto diagnostics = utils::Diagnostics();
    auto scanner = front::Scanner(source, diagnostics);
    auto parser = front::Parser(source, scanner.tokenize(), diagnostics);
    std::ignore = parser.parse_program();

    std::vector<std::string> codes;
    for (const auto& report : diagnostics.reports()) {
        codes.push_back(report.code().value_or("<none>"));
    }

    return codes;
}

static const std::vector<std::string> INVALID_CHAR_LITERAL{ "E1004" };

TEST(ScannerCharacters, AcceptsEscapeSequences) {
    for (const auto* literal : { "'\\n'", "'\\t'", "'\\r'", "'\\0'", "'\\\\'", "'\\''" }) {
        EXPECT_TRUE(literal_errors(literal).empty()) << literal;
    }
}

TEST(ScannerCharacters, ReportsUnknownEscapeSequence) {
    EXPECT_EQ(literal_errors("'\\q'"), INVALID_CHAR_LITERAL);
}

TEST(ScannerCharacters, ReportsUnescapedQuote) {
    EXPECT_EQ(literal_errors("'''"), INVALID_CHAR_LITERAL);
}

TEST(ScannerCharacters, ReportsMissingClosingQuote) {
    EXPECT_EQ(literal_errors("'a"), INVALID_CHAR_LITERAL);

    // The backslash escapes the closing quote, thus the literal is never closed
    EXPECT_EQ(literal_errors("'\\'"), INVALID_CHAR_LITERAL);
}

TEST(ScannerCharacters, ReportsEmptyLiteral) {
    EXPECT_EQ(literal_errors("''"), INVALID_CHAR_LITERAL);
}

TEST(ScannerCharacters, ReportsMultipleCharacters) {
    EXPECT_EQ(literal_errors("'ab'"), INVALID_CHAR_LITERAL);
    EXPECT_EQ(literal_errors("'\\nn'"), INVALID_CHAR_LITERAL);
}

TEST(ScannerCharacters, ReportsNonAsciiCharacters) {
    EXPECT_EQ(literal_errors("'ä'"), INVALID_CHAR_LITERAL);
}

TEST(ScannerCharacters, ContinuesAfterInvalidLiteral) {
    // The rest of the line is still scanned after the malformed literal
    EXPECT_EQ(literal_errors("'ab' + 1"), INVALID_CHAR_LITERAL);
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
