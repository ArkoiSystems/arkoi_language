#include <algorithm>
#include <filesystem>
#include <fstream>
#include <memory>
#include <string>
#include <tuple>
#include <utility>
#include <vector>

#include "gtest/gtest.h"

#include "arkoi_language/utils/driver.hpp"

using namespace arkoi;

static const std::string PROGRAM_FILES = TEST_PATH "/arkoi_language/e2e/programs/";

static std::vector<std::filesystem::path> collect_programs() {
    std::vector<std::filesystem::path> programs;

    for (const auto& entry : std::filesystem::directory_iterator(PROGRAM_FILES)) {
        if (!entry.is_regular_file()) continue;
        if (entry.path().extension() != ".ark") continue;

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

class EndToEnd : public testing::TestWithParam<Parameters> {
protected:
    void SetUp() override {
        // Every test uses its own directory, so they can run in parallel and never write to the source tree.
        _directory = utils::generate_temp_path();
        std::filesystem::create_directory(_directory);
    }

    void TearDown() override {
        std::filesystem::remove_all(_directory);
    }

    std::filesystem::path _directory;
};

TEST_P(EndToEnd, ExitsSuccessfully) {
    const auto& [program_path, level] = GetParam();

    const auto source = std::make_shared<pretty_diagnostics::FileSource>(program_path.string());

    const auto asm_path = (_directory / "program.s").string();
    { // Compile the source to assembly
        std::ofstream asm_ostream(asm_path);
        ASSERT_EQ(0, utils::compile(source, nullptr, nullptr, &asm_ostream, level));
    }

    const auto obj_path = (_directory / "program.o").string();
    { // Assemble the compiled source
        std::ofstream obj_ostream(obj_path);
        ASSERT_EQ(0, utils::assemble(asm_path, obj_ostream));
    }

    const auto bin_path = (_directory / "program.out").string();
    { // Link the assembled source
        std::ofstream bin_ostream(bin_path);
        ASSERT_EQ(0, utils::link({ obj_path }, bin_ostream));
    }

    // Run the resulting binary
    EXPECT_EQ(0, utils::run_binary(bin_path));
}

INSTANTIATE_TEST_SUITE_P(
    Programs,
    EndToEnd,
    testing::Combine(
        testing::ValuesIn(collect_programs()),
        testing::Values(utils::OptimizationLevel::None, utils::OptimizationLevel::Common)
    ),
    test_name
);
