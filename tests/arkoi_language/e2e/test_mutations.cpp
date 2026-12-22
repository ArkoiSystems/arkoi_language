#include <array>
#include <cctype>
#include <cstdint>
#include <cstdlib>
#include <filesystem>
#include <format>
#include <optional>
#include <random>
#include <string>
#include <string_view>
#include <vector>

#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/driver.hpp"

#include "support/analyze.hpp"
#include "support/files.hpp"
#include "support/report_collector.hpp"

using namespace arkoi;

static const std::filesystem::path PROGRAM_FILES = std::filesystem::path(TEST_PATH) / "arkoi_language/e2e/programs";

// The nightly run sets these to try many more mutants, and other ones each night.
static constexpr std::string_view MUTANTS_VARIABLE = "ARKOI_MUTANTS";
static constexpr std::string_view FIRST_SEED_VARIABLE = "ARKOI_MUTANT_SEED";
static constexpr uint32_t DEFAULT_MUTANTS = 20;
static constexpr uint32_t DEFAULT_FIRST_SEED = 0;

static constexpr uint32_t MOST_CHANGES = 3;

// Characters that no program contains, which the scanner has to reject.
static constexpr std::array STRANGE_CHARACTERS{
    '\t', '"', '\'', '\\', '#', '\r', '\0', '\x7f', '\x80', '\xff',
};

enum class Change {
    Delete,
    Duplicate,
    Replace,
    Swap,
    DeleteLine,
    DuplicateLine,
    InsertCharacter,
};

static constexpr std::array CHANGES{
    Change::Delete,     Change::Duplicate,     Change::Replace,         Change::Swap,
    Change::DeleteLine, Change::DuplicateLine, Change::InsertCharacter,
};

static bool is_word(const char character) {
    return std::isalnum(static_cast<unsigned char>(character)) != 0 || character == '_' || character == '@' ||
        character == '.';
}

// Splits a source into words, runs of spaces and single other characters, so a change keeps most words whole.
static std::vector<std::string> split_pieces(const std::string_view source) {
    std::vector<std::string> pieces;
    for (size_t index = 0; index < source.size();) {
        const auto start = index;
        if (is_word(source[index])) {
            while (index < source.size() && is_word(source[index])) {
                index++;
            }
        } else if (source[index] == ' ') {
            while (index < source.size() && source[index] == ' ') {
                index++;
            }
        } else {
            index++;
        }

        pieces.emplace_back(source.substr(start, index - start));
    }

    return pieces;
}

// The modulo instead of a distribution keeps the mutants the same with every standard library.
static size_t pick(std::mt19937& generator, const size_t count) {
    return generator() % count;
}

// Returns the first and one past the last piece of the line that contains a piece.
static std::pair<size_t, size_t> line_around(const std::vector<std::string>& pieces, const size_t index) {
    size_t start = index;
    while (start > 0 && pieces[start - 1] != "\n") {
        start--;
    }

    size_t end = index;
    while (end < pieces.size() && pieces[end] != "\n") {
        end++;
    }

    return { start, std::min(end + 1, pieces.size()) };
}

static void apply(std::vector<std::string>& pieces, const Change change, std::mt19937& generator) {
    const auto index = pick(generator, pieces.size());
    const auto pieces_at = [&](const size_t offset) { return pieces.begin() + static_cast<std::ptrdiff_t>(offset); };

    switch (change) {
        case Change::Delete: pieces.erase(pieces_at(index)); break;
        case Change::Duplicate: pieces.insert(pieces_at(index), pieces[index]); break;
        case Change::Replace: pieces[index] = pieces[pick(generator, pieces.size())]; break;
        case Change::Swap: std::swap(pieces[index], pieces[(index + 1) % pieces.size()]); break;
        case Change::DeleteLine: {
            const auto [start, end] = line_around(pieces, index);
            pieces.erase(pieces_at(start), pieces_at(end));
            break;
        }
        case Change::DuplicateLine: {
            const auto [start, end] = line_around(pieces, index);
            const std::vector line(pieces_at(start), pieces_at(end));
            pieces.insert(pieces_at(end), line.begin(), line.end());
            break;
        }
        case Change::InsertCharacter: {
            const auto character = STRANGE_CHARACTERS[pick(generator, STRANGE_CHARACTERS.size())];
            pieces.insert(pieces_at(index), std::string(1, character));
            break;
        }
    }
}

static uint32_t from_environment(const std::string_view name, const uint32_t fallback) {
    const char* value = std::getenv(std::string(name).c_str());
    return value == nullptr ? fallback : static_cast<uint32_t>(std::stoul(value));
}

// Changes a source in one to `MOST_CHANGES` places, where the same seed always gives the same mutant.
static std::string mutate(const std::string& source, const uint32_t seed) {
    std::mt19937 generator(seed);

    auto pieces = split_pieces(source);
    const auto changes = 1 + pick(generator, MOST_CHANGES);
    for (size_t count = 0; count < changes && !pieces.empty(); count++) {
        apply(pieces, CHANGES[pick(generator, CHANGES.size())], generator);
    }

    std::string mutant;
    for (const auto& piece : pieces) {
        mutant += piece;
    }

    return mutant;
}

class MutatedProgram : public testing::TestWithParam<std::filesystem::path> { };

// Whatever a mistake in the source looks like, the compiler must report it instead of crashing.
TEST_P(MutatedProgram, OnlyReportsDiagnostics) {
    const auto source = test::read_file(GetParam());
    const auto first_seed = from_environment(FIRST_SEED_VARIABLE, DEFAULT_FIRST_SEED);
    const auto mutants = from_environment(MUTANTS_VARIABLE, DEFAULT_MUTANTS);

    for (uint32_t seed = first_seed; seed < first_seed + mutants; seed++) {
        const auto mutant = mutate(source, seed);
        SCOPED_TRACE(std::format("Mutant {}, which {}={} {}=1 tries alone:\n{}",
                                 seed,
                                 FIRST_SEED_VARIABLE,
                                 seed,
                                 MUTANTS_VARIABLE,
                                 mutant));

        test::ReportCollector collector;
        pretty_diagnostics::DiagnosticSink diagnostics(collector);
        diagnostics.set_filter(utils::hide_progress);

        // The levels take turns, so the mutants reach both without compiling each of them twice.
        const utils::CompileOptions options{
            .opt_level = seed % 2 == 0 ? utils::OptimizationLevel::None : utils::OptimizationLevel::Common,
            .runtime = utils::Runtime::Libc,
            .emit_assembly = true,
            .emit_cfg = true,
            .emit_il = true,
        };

        std::optional<utils::CompileResult> result;
        EXPECT_NO_THROW(result = utils::compile(pretty_diagnostics::make_source(mutant), options, diagnostics));
        EXPECT_EQ(result.has_value(), test::error_codes(collector.reports()).empty());
    }
}

INSTANTIATE_TEST_SUITE_P(Files,
                         MutatedProgram,
                         testing::ValuesIn(test::collect_files(PROGRAM_FILES, ".ark")),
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
