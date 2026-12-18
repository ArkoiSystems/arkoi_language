#include <sstream>
#include <string>

#include "gtest/gtest.h"

#include "pretty_diagnostics/renderers/text_renderer.hpp"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/reports.hpp"

using namespace pretty_diagnostics;
using namespace arkoi;

class Diagnostics : public testing::Test {
protected:
    std::ostringstream _output;
    TextRenderer _renderer;
    DiagnosticSink _diagnostics{ _renderer, _output };
};

TEST_F(Diagnostics, ProgressCanBeHidden) {
    _diagnostics.report(reports::Progress{
        .stage = "linking",
        .details = "ld first.o",
    });
    EXPECT_EQ(_output.str(), "info[linking]: ld first.o\n");

    _diagnostics.set_filter(utils::hide_progress);
    _diagnostics.report(reports::Progress{
        .stage = "linking",
        .details = "ld second.o",
    });
    _diagnostics.report(reports::MissingFile{
        .path = "main.ark",
    });

    EXPECT_EQ(_output.str(), "info[linking]: ld first.o\nerror[E0001]: The file 'main.ark' doesn't exist\n");
    EXPECT_TRUE(_diagnostics.has_errors());
}

TEST_F(Diagnostics, OnlyProgressIsNeverWrapped) {
    const auto command = "ld " + std::string(100, 'A') + " " + std::string(100, 'B');

    _diagnostics.report(reports::Progress{
        .stage = "linking",
        .details = command,
    });
    EXPECT_EQ(_output.str(), "info[linking]: " + command + "\n");

    _output.str("");
    _diagnostics.report(reports::InvalidArguments{
        .reason = command,
    });
    EXPECT_FALSE(_output.str().contains(command));
}

TEST_F(Diagnostics, InternalErrorBlamesTheCompiler) {
    const utils::InternalError error("The IL is invalid", "Block 'L1' is empty");
    EXPECT_STREQ(error.what(), "The IL is invalid\nBlock 'L1' is empty");

    _diagnostics.report(error.report());

    EXPECT_EQ(_output.str(),
              "bug: The IL is invalid\n"
              "   │ Note: Block 'L1' is empty\n"
              "   │ Help: This is a bug in the compiler, not in your program\n"
              "   ╯\n");
}
