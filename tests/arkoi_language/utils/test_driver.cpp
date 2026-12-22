#include <csignal>
#include <cstdlib>
#include <filesystem>
#include <format>
#include <string>
#include <tuple>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/driver.hpp"

#include "support/analyze.hpp"
#include "support/files.hpp"
#include "support/report_collector.hpp"
#include "support/temporary_directory.hpp"

using testing::ElementsAre;
using testing::HasSubstr;
using testing::IsEmpty;
using namespace arkoi;

static const utils::LinkOptions LINK_WITH_LIBC{
    .libraries = { },
    .runtime = utils::Runtime::Libc,
};

class Driver : public test::TemporaryDirectoryTest {
protected:
    [[nodiscard]] std::string create_file(const std::string& name, const std::string& contents) const {
        const auto path = (_directory.path() / name).string();
        test::write_file(path, contents);
        return path;
    }

    [[nodiscard]] std::string create_script(const std::string& contents) const {
        const auto path = create_file("program.out", "#!/bin/sh\n" + contents);
        std::filesystem::permissions(path, std::filesystem::perms::owner_all);
        return path;
    }

    [[nodiscard]] std::vector<std::string> codes() const { return test::error_codes(_collector.reports()); }

    test::ReportCollector _collector;
    pretty_diagnostics::DiagnosticSink _diagnostics{ _collector };
};

// The assembler and linker are searched in the PATH, thus an empty directory hides them.
class DriverWithoutTools : public Driver {
protected:
    void SetUp() override {
        _previous_path = std::getenv("PATH");
        setenv("PATH", _directory.path().c_str(), true);
    }

    void TearDown() override { setenv("PATH", _previous_path.c_str(), true); }

    std::string _previous_path;
};

TEST_F(Driver, ReportsAMissingSource) {
    EXPECT_EQ(utils::read_source(_directory.path() / "missing.ark", _diagnostics), nullptr);
    EXPECT_THAT(codes(), ElementsAre("E0001"));
}

TEST_F(Driver, ReportsADirectoryAsSource) {
    EXPECT_EQ(utils::read_source(_directory.path(), _diagnostics), nullptr);
    EXPECT_THAT(codes(), ElementsAre("E0001"));
}

TEST_F(Driver, ReportsASourceWithATooLongName) {
    EXPECT_EQ(utils::read_source(_directory.path() / std::string(300, 'a'), _diagnostics), nullptr);
    EXPECT_THAT(codes(), ElementsAre("E0001"));
}

TEST_F(Driver, ReportsAnUnwritableFile) {
    EXPECT_FALSE(utils::write_output(_directory.path() / "missing" / "program.s", "nop\n", _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0002"));
}

TEST_F(Driver, ReportsInvalidAssemblyAsAnInternalError) {
    const auto path = create_file("program.s", "this is no assembly\n");
    const auto output = _directory.path() / "program.o";

    try {
        std::ignore = utils::assemble(path, output, _diagnostics);
        FAIL() << "The invalid assembly was accepted";
    } catch (const utils::InternalError& error) {
        EXPECT_THAT(error.report().notes(), ElementsAre(HasSubstr("no such instruction")));
    }
}

TEST_F(Driver, ReportsAnUnwritableObjectFile) {
    const auto path = create_file("program.s", "nop\n");

    EXPECT_FALSE(utils::assemble(path, _directory.path() / "missing" / "program.o", _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0002"));
}

TEST_F(DriverWithoutTools, ReportsAMissingAssembler) {
    const auto path = create_file("program.s", "nop\n");
    const auto output = _directory.path() / "program.o";

    EXPECT_FALSE(utils::assemble(path, output, _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0003"));
}

TEST_F(Driver, ReportsAnUnwritableExecutable) {
    EXPECT_FALSE(
        utils::link({ "program.o" }, _directory.path() / "missing" / "program.out", LINK_WITH_LIBC, _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0002"));
}

TEST_F(Driver, ReportsALinkerError) {
    const auto path = create_file("program.o", "this is no object file\n");
    const auto output = _directory.path() / "program.out";

    EXPECT_FALSE(utils::link({ path }, output, LINK_WITH_LIBC, _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0004"));
}

TEST_F(DriverWithoutTools, ReportsAMissingLinker) {
    const auto output = _directory.path() / "program.out";

    EXPECT_FALSE(utils::link({ "program.o" }, output, LINK_WITH_LIBC, _diagnostics));
    EXPECT_THAT(codes(), ElementsAre("E0003"));
}

TEST_F(Driver, ReturnsTheExitCodeOfTheProgram) {
    const auto path = create_script("exit 42\n");

    EXPECT_EQ(utils::run_binary(path, _diagnostics), 42);
    EXPECT_THAT(codes(), IsEmpty());
}

TEST_F(Driver, ReportsTheSignalThatTerminatedTheProgram) {
    const auto path = create_script("kill -SEGV $$\n");

    EXPECT_EQ(utils::run_binary(path, _diagnostics), utils::EXIT_SIGNAL_OFFSET + SIGSEGV);
    ASSERT_THAT(codes(), ElementsAre("E0006"));
    EXPECT_THAT(_collector.reports().back().message(), HasSubstr(std::format("signal {}", SIGSEGV)));
}

TEST_F(Driver, ReportsAProgramThatIsNotExecutable) {
    EXPECT_EQ(utils::run_binary(create_file("program.out", ""), _diagnostics), utils::EXIT_COMMAND_NOT_FOUND);
    EXPECT_THAT(codes(), ElementsAre("E0005"));
}

TEST_F(Driver, ReportsAMissingProgram) {
    EXPECT_EQ(utils::run_binary(_directory.path() / "missing.out", _diagnostics), utils::EXIT_COMMAND_NOT_FOUND);
    EXPECT_THAT(codes(), ElementsAre("E0005"));
}

TEST(TemporaryDirectory, RemovesItselfWithItsFiles) {
    std::filesystem::path path;
    {
        const utils::TemporaryDirectory directory;
        path = directory.path();
        test::write_file(path / "program.s", "nop\n");
        EXPECT_TRUE(std::filesystem::exists(path / "program.s"));
    }

    EXPECT_FALSE(std::filesystem::exists(path));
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
