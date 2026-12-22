#include <filesystem>
#include <print>
#include <sstream>

#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "../../support/snapshot.hpp"

#include "arkoi_language/ast/ast_printer.hpp"
#include "arkoi_language/front/parser.hpp"
#include "arkoi_language/front/scanner.hpp"

static const std::string SCANNER_FILES = TEST_PATH "/arkoi_language/snapshot/scanner/";

TEST(Snapshot, Scanner) {
    for (const auto& entry : std::filesystem::directory_iterator(SCANNER_FILES)) {
        if (!entry.is_regular_file()) {
            continue;
        }
        if (entry.path().extension() != ".ark") {
            continue;
        }

        const auto file_name = entry.path().filename().stem().string();
        const auto file_path = entry.path().string();

        const auto source = pretty_diagnostics::load_source(file_path, TEST_PATH);

        pretty_diagnostics::TextRenderer renderer;
        pretty_diagnostics::DiagnosticSink diagnostics(renderer);
        auto scanner = arkoi::front::Scanner(source, diagnostics);

        std::stringstream output;
        for (const auto& token : scanner.tokenize()) {
            std::println(output, "{}", token);
        }

        EXPECT_FALSE(diagnostics.has_errors());

        const auto snapshot_path = entry.path().parent_path() / (file_name + ".snapshot");
        EXPECT_SNAPSHOT_EQ(file_name, snapshot_path.string(), output.str());
    }
}

static const std::string PARSER_FILES = TEST_PATH "/arkoi_language/snapshot/parser/";

TEST(Snapshot, Parser) {
    for (const auto& entry : std::filesystem::directory_iterator(PARSER_FILES)) {
        if (!entry.is_regular_file()) {
            continue;
        }
        if (entry.path().extension() != ".ark") {
            continue;
        }

        const auto file_name = entry.path().filename().stem().string();
        const auto file_path = entry.path().string();

        const auto source = pretty_diagnostics::load_source(file_path, TEST_PATH);

        pretty_diagnostics::TextRenderer renderer;
        pretty_diagnostics::DiagnosticSink diagnostics(renderer);
        auto scanner = arkoi::front::Scanner(source, diagnostics);
        auto parser = arkoi::front::Parser(source, scanner.tokenize(), diagnostics);
        auto program = parser.parse_program();

        EXPECT_FALSE(diagnostics.has_errors());

        std::stringstream output;
        arkoi::ast::ASTPrinter(output).print(program);

        const auto snapshot_path = entry.path().parent_path() / (file_name + ".snapshot");
        EXPECT_SNAPSHOT_EQ(file_name, snapshot_path.string(), output.str());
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
