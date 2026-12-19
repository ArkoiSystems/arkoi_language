#include <csignal>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <string>
#include <tuple>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/driver.hpp"

#include "../../support/analyze.hpp"
#include "../../support/temporary_directory.hpp"

using testing::ElementsAre;
using testing::HasSubstr;
using testing::IsEmpty;
using namespace arkoi;

class Driver : public TemporaryDirectoryTest {
protected:
    [[nodiscard]] std::string create_file(const std::string& name, const std::string& contents) const {
        const auto path = (_directory / name).string();
        std::ofstream(path) << contents;
        return path;
    }

    [[nodiscard]] std::vector<std::string> codes() const { return error_codes(_collector.reports()); }

    ReportCollector _collector;
    pretty_diagnostics::DiagnosticSink _diagnostics{ _collector };
};

// The assembler and linker are searched in the PATH, thus an empty directory hides them.
class DriverWithoutTools : public Driver {
protected:
    void SetUp() override {
        Driver::SetUp();

        _previous_path = std::getenv("PATH");
        setenv("PATH", _directory.c_str(), true);
    }

    void TearDown() override {
        setenv("PATH", _previous_path.c_str(), true);

        Driver::TearDown();
    }

    std::string _previous_path;
};

TEST_F(Driver, ReportsAMissingSource) {
    EXPECT_EQ(utils::read_source(_directory / "missing.ark", _diagnostics), nullptr);
    EXPECT_THAT(codes(), ElementsAre("E0001"));
}

TEST_F(Driver, ReportsADirectoryAsSource) {
    EXPECT_EQ(utils::read_source(_directory, _diagnostics), nullptr);
    EXPECT_THAT(codes(), ElementsAre("E0001"));
}

TEST_F(Driver, ReportsAnUnwritableFile) {
    EXPECT_FALSE(utils::open_output(_directory / "missing" / "program.s", _diagnostics).is_open());
    EXPECT_THAT(codes(), ElementsAre("E0002"));
}

TEST_F(Driver, ReportsAMissingAssemblyFile) {
    std::ofstream output(_directory / "program.o");

    EXPECT_FALSE(utils::assemble((_directory / "missing.s").string(), output, _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0001"));
}

TEST_F(Driver, InvalidAssemblyIsAnInternalError) {
    const auto path = create_file("program.s", "this is no assembly\n");
    std::ofstream output(_directory / "program.o");

    try {
        std::ignore = utils::assemble(path, output, _diagnostics);
        FAIL() << "The invalid assembly was accepted";
    } catch (const utils::InternalError& error) {
        EXPECT_THAT(error.report().notes(), ElementsAre(HasSubstr("no such instruction")));
    }
}

TEST_F(Driver, ReportsALinkerError) {
    const auto path = create_file("program.o", "this is no object file\n");
    std::ofstream output(_directory / "program.out");

    EXPECT_FALSE(utils::link({ path }, output, _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0004"));
}

TEST_F(DriverWithoutTools, ReportsAMissingAssembler) {
    const auto path = create_file("program.s", "nop\n");
    std::ofstream output(_directory / "program.o");

    EXPECT_FALSE(utils::assemble(path, output, _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0003"));
}

TEST_F(DriverWithoutTools, ReportsAMissingLinker) {
    std::ofstream output(_directory / "program.out");

    EXPECT_FALSE(utils::link({ "program.o" }, output, _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0003"));
}

TEST_F(Driver, ReturnsTheExitCodeOfTheProgram) {
    const auto path = create_file("program.out", "#!/bin/sh\nexit 42\n");

    EXPECT_EQ(utils::run_binary(path, _diagnostics), 42);
    EXPECT_THAT(codes(), IsEmpty());
}

TEST_F(Driver, ReportsTheSignalThatTerminatedTheProgram) {
    const auto path = create_file("program.out", "#!/bin/sh\nkill -SEGV $$\n");

    EXPECT_EQ(utils::run_binary(path, _diagnostics), 128 + SIGSEGV);
    ASSERT_THAT(codes(), ElementsAre("E0006"));
    EXPECT_THAT(_collector.reports().back().message(), HasSubstr("signal 11"));
}

TEST_F(Driver, ReportsAMissingProgram) {
    EXPECT_EQ(utils::run_binary((_directory / "missing.out").string(), _diagnostics), 127);
    EXPECT_THAT(codes(), ElementsAre("E0005"));
}
