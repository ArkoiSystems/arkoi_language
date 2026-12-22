#include <filesystem>
#include <format>
#include <string>

#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/ast/tree_view.hpp"
#include "arkoi_language/front/parser.hpp"
#include "arkoi_language/front/scanner.hpp"

#include "support/files.hpp"
#include "support/snapshot.hpp"

using namespace arkoi;

static const std::filesystem::path SCANNER_FILES =
    std::filesystem::path(TEST_PATH) / "arkoi_language/front/snapshots/scanner";
static const std::filesystem::path PARSER_FILES =
    std::filesystem::path(TEST_PATH) / "arkoi_language/front/snapshots/parser";

// Every source next to its snapshot is one test, whose snapshot has the same name with the extension .snapshot.
class ScannerSnapshot : public testing::TestWithParam<std::filesystem::path> { };
class ParserSnapshot : public testing::TestWithParam<std::filesystem::path> { };

TEST_P(ScannerSnapshot, MatchesTheTokens) {
    const auto& path = GetParam();
    const auto source = pretty_diagnostics::load_source(path, TEST_PATH);

    pretty_diagnostics::TextRenderer renderer;
    pretty_diagnostics::DiagnosticSink diagnostics(renderer);
    auto scanner = front::Scanner(source, diagnostics);

    std::string tokens;
    for (const auto& token : scanner.tokenize()) {
        tokens += std::format("{}\n", token);
    }

    EXPECT_FALSE(diagnostics.has_errors());
    test::expect_snapshot(std::filesystem::path(path).replace_extension(".snapshot"), tokens);
}

TEST_P(ParserSnapshot, MatchesTheTree) {
    const auto& path = GetParam();
    const auto source = pretty_diagnostics::load_source(path, TEST_PATH);

    pretty_diagnostics::TextRenderer renderer;
    pretty_diagnostics::DiagnosticSink diagnostics(renderer);
    auto scanner = front::Scanner(source, diagnostics);
    auto parser = front::Parser(source, scanner.tokenize(), diagnostics);
    auto program = parser.parse_program();

    EXPECT_FALSE(diagnostics.has_errors());
    test::expect_snapshot(std::filesystem::path(path).replace_extension(".snapshot"),
                          std::format("{}", ast::TreeView(program)));
}

INSTANTIATE_TEST_SUITE_P(Files,
                         ScannerSnapshot,
                         testing::ValuesIn(test::collect_files(SCANNER_FILES, ".ark")),
                         test::file_test_name);

INSTANTIATE_TEST_SUITE_P(Files,
                         ParserSnapshot,
                         testing::ValuesIn(test::collect_files(PARSER_FILES, ".ark")),
                         test::file_test_name);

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
