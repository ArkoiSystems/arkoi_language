#include <memory>
#include <string>
#include <tuple>
#include <vector>

#include "gtest/gtest.h"

#include "arkoi_language/front/scanner.hpp"

using namespace arkoi;

static std::vector<std::string> scan_errors(const std::string& code) {
    const auto source = std::make_shared<pretty_diagnostics::StringSource>(code);

    auto diagnostics = utils::Diagnostics();
    auto scanner = front::Scanner(source, diagnostics);
    std::ignore = scanner.tokenize();

    std::vector<std::string> codes;
    for (const auto& report : diagnostics.reports()) {
        codes.push_back(report.code().value_or("<none>"));
    }

    return codes;
}

static std::string first_scan_error(const std::string& code) {
    const auto errors = scan_errors(code);
    return errors.empty() ? "<none>" : errors.front();
}

TEST(ScannerCharacters, AcceptsEscapeSequences) {
    EXPECT_TRUE(scan_errors("'\\n' '\\t' '\\r' '\\0' '\\\\' '\\''\n").empty());
}

TEST(ScannerCharacters, RejectsUnknownEscapeSequences) {
    EXPECT_EQ(first_scan_error("'\\q'\n"), "E1002");
}

TEST(ScannerCharacters, RejectsUnescapedQuote) {
    EXPECT_EQ(first_scan_error("'''\n"), "E1002");
}

TEST(ScannerCharacters, RejectsUnescapedBackslash) {
    // The backslash escapes the closing quote, thus the literal is never terminated
    EXPECT_EQ(first_scan_error("'\\'\n"), "E1001");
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
