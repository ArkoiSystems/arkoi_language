#include <cstdint>
#include <filesystem>
#include <format>
#include <optional>
#include <set>
#include <sstream>
#include <string>
#include <string_view>
#include <tuple>
#include <utility>
#include <vector>

#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/driver.hpp"

#include "support/environment.hpp"
#include "support/files.hpp"
#include "support/snapshot.hpp"
#include "support/temporary_directory.hpp"

using namespace arkoi;

static const std::filesystem::path PROGRAM_FILES = std::filesystem::path(TEST_PATH) / "arkoi_language/e2e/programs";
static const std::filesystem::path SNAPSHOT_FILES = std::filesystem::path(TEST_PATH) / "arkoi_language/e2e/snapshots";

using Parameters = std::tuple<std::filesystem::path, utils::OptimizationLevel>;

static std::string_view level_name(const utils::OptimizationLevel level) {
    switch (level) {
        case utils::OptimizationLevel::None: return "O0";
        case utils::OptimizationLevel::Common: return "O1";
    }

    std::unreachable();
}

static std::string name_with_level(const testing::TestParamInfo<Parameters>& info) {
    const auto& [program_path, level] = info.param;
    return std::format("{}_{}", test::test_name(program_path), level_name(level));
}

class Program : public test::TemporaryDirectoryTest, public testing::WithParamInterface<Parameters> {
protected:
    void SetUp() override { _diagnostics.set_filter(utils::hide_progress); }

    // The path of the source is relative to the tests, so its outputs are the same on every machine.
    [[nodiscard]] std::optional<utils::CompileResult> compile(const utils::CompileOptions& options) {
        const auto source = pretty_diagnostics::load_source(program_path(), TEST_PATH);
        return utils::compile(source, options, _diagnostics);
    }

    [[nodiscard]] std::optional<std::string> compile_to_assembly(const utils::Runtime runtime) {
        const auto result = compile({
            .opt_level = level(),
            .runtime = runtime,
            .emit_assembly = true,
            .emit_cfg = false,
            .emit_il = false,
        });
        return result ? result->assembly : std::nullopt;
    }

    [[nodiscard]] const std::filesystem::path& program_path() const { return std::get<0>(GetParam()); }

    [[nodiscard]] utils::OptimizationLevel level() const { return std::get<1>(GetParam()); }

    void expect_success(const std::string& assembly, utils::Runtime runtime) {
        const auto asm_path = (_directory.path() / "program.s").string();
        test::write_file(asm_path, assembly);

        const auto obj_path = (_directory.path() / "program.o").string();
        ASSERT_TRUE(utils::assemble(asm_path, obj_path, _diagnostics));

        const auto bin_path = (_directory.path() / "program.out").string();
        const utils::LinkOptions options{
            .libraries = { },
            .runtime = runtime,
        };

        ASSERT_TRUE(utils::link({ obj_path }, bin_path, options, _diagnostics));

        EXPECT_EQ(0, utils::run_binary(bin_path, _diagnostics));
    }

    pretty_diagnostics::TextRenderer _renderer;
    pretty_diagnostics::DiagnosticSink _diagnostics{ _renderer };
};

// Crashes the program before a call if the stack isn't aligned to 16 bytes.
static std::string check_alignment(const std::string& assembly) {
    std::istringstream input(assembly);
    std::ostringstream output;

    size_t checks = 0;
    for (std::string line; std::getline(input, line);) {
        if (line.starts_with("\tcall ")) {
            output << std::format("\ttest rsp, 15\n\tjz .Laligned{0}\n\tud2\n.Laligned{0}:\n", checks++);
        }
        output << line << "\n";
    }

    return output.str();
}

TEST_P(Program, ExitsSuccessfully) {
    const auto assembly = compile_to_assembly(utils::Runtime::Libc);
    ASSERT_TRUE(assembly);

    expect_success(*assembly, utils::Runtime::Libc);
}

TEST_P(Program, ExitsSuccessfullyWithoutLibc) {
    const auto assembly = compile_to_assembly(utils::Runtime::None);
    ASSERT_TRUE(assembly);

    expect_success(*assembly, utils::Runtime::None);
}

TEST_P(Program, AlignsTheStackAtEveryCall) {
    const auto assembly = compile_to_assembly(utils::Runtime::Libc);
    ASSERT_TRUE(assembly);

    const auto checked = check_alignment(*assembly);
    if (checked == *assembly) {
        GTEST_SKIP() << "The program doesn't call any function";
    }

    expect_success(checked, utils::Runtime::Libc);
}

// The compiled blocks and instructions have other addresses each time, which must not have an effect. Two compilations
// already show a difference, while the nightly run sets the variable to compile each program many more times.
TEST_P(Program, GeneratesTheSameOutputEveryTime) {
    static constexpr std::string_view REPETITIONS_VARIABLE = "ARKOI_REPETITIONS";
    static constexpr uint32_t DEFAULT_REPETITIONS = 2;

    const auto repetitions = test::from_environment(REPETITIONS_VARIABLE, DEFAULT_REPETITIONS);

    std::set<std::string> texts;
    for (uint32_t index = 0; index < repetitions; index++) {
        const auto result = compile({
            .opt_level = level(),
            .runtime = utils::Runtime::Libc,
            .emit_assembly = true,
            .emit_cfg = true,
            .emit_il = true,
        });
        ASSERT_TRUE(result);
        texts.insert(*result->il + *result->cfg + *result->assembly);
    }

    EXPECT_EQ(texts.size(), 1);
}

// The outputs only change on purpose, which the snapshots show in the commit that changes them.
TEST_P(Program, MatchesItsSnapshots) {
    const auto result = compile({
        .opt_level = level(),
        .runtime = utils::Runtime::Libc,
        .emit_assembly = true,
        .emit_cfg = false,
        .emit_il = true,
    });
    ASSERT_TRUE(result);

    const auto snapshots = SNAPSHOT_FILES / program_path().stem();
    test::expect_snapshot(snapshots / std::format("{}.il", level_name(level())), *result->il);
    test::expect_snapshot(snapshots / std::format("{}.s", level_name(level())), *result->assembly);
}

INSTANTIATE_TEST_SUITE_P(
    Files,
    Program,
    testing::Combine(testing::ValuesIn(test::collect_files(PROGRAM_FILES, ".ark")),
                     testing::Values(utils::OptimizationLevel::None, utils::OptimizationLevel::Common)),
    name_with_level);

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
