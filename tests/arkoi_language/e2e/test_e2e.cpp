#include <algorithm>
#include <filesystem>
#include <fstream>
#include <string>
#include <tuple>
#include <utility>
#include <vector>

#include "gtest/gtest.h"

#include "pretty_diagnostics/renderers/text_renderer.hpp"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/driver.hpp"

#include "../../support/temporary_directory.hpp"

using namespace arkoi;

static const std::string PROGRAM_FILES = TEST_PATH "/arkoi_language/e2e/programs/";

static std::vector<std::filesystem::path> collect_programs() {
    std::vector<std::filesystem::path> programs;

    for (const auto& entry : std::filesystem::directory_iterator(PROGRAM_FILES)) {
        if (!entry.is_regular_file()) {
            continue;
        }
        if (entry.path().extension() != ".ark") {
            continue;
        }

        programs.push_back(entry.path());
    }

    // The directory order is unspecified, thus sort the programs to keep the test order stable.
    std::ranges::sort(programs);

    return programs;
}

using Parameters = std::tuple<std::filesystem::path, utils::OptimizationLevel>;

static std::string test_name(const testing::TestParamInfo<Parameters>& info) {
    const auto& [program_path, level] = info.param;

    switch (level) {
        case utils::OptimizationLevel::None: return program_path.stem().string() + "_O0";
        case utils::OptimizationLevel::Common: return program_path.stem().string() + "_O1";
    }

    std::unreachable();
}

class EndToEnd : public TemporaryDirectoryTest, public testing::WithParamInterface<Parameters> {
protected:
    void SetUp() override {
        TemporaryDirectoryTest::SetUp();

        _diagnostics.set_filter(utils::hide_progress);
    }

    pretty_diagnostics::TextRenderer _renderer;
    pretty_diagnostics::DiagnosticSink _diagnostics{ _renderer };
};

TEST_P(EndToEnd, ExitsSuccessfully) {
    const auto& [program_path, level] = GetParam();

    const auto source = pretty_diagnostics::load_source(program_path);

    const auto asm_path = (_directory / "program.s").string();
    { // Compile the source to assembly
        std::ofstream asm_ostream(asm_path);
        ASSERT_TRUE(utils::compile(source, nullptr, nullptr, &asm_ostream, level, _diagnostics));
    }

    const auto obj_path = (_directory / "program.o").string();
    { // Assemble the compiled source
        std::ofstream obj_ostream(obj_path);
        ASSERT_TRUE(utils::assemble(asm_path, obj_ostream, _diagnostics));
    }

    const auto bin_path = (_directory / "program.out").string();
    { // Link the assembled source
        std::ofstream bin_ostream(bin_path);
        ASSERT_TRUE(utils::link({ obj_path }, bin_ostream, _diagnostics));
    }

    // Run the resulting binary
    EXPECT_EQ(0, utils::run_binary(bin_path, _diagnostics));
}

INSTANTIATE_TEST_SUITE_P(
    Programs,
    EndToEnd,
    testing::Combine(testing::ValuesIn(collect_programs()),
                     testing::Values(utils::OptimizationLevel::None, utils::OptimizationLevel::Common)),
    test_name);
