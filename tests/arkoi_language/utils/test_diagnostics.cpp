#include <format>
#include <sstream>
#include <string>

#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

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

TEST_F(Diagnostics, HidesTheProgressWithItsFilter) {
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

TEST_F(Diagnostics, WrapsEverythingButTheProgress) {
    const auto command = std::format("ld {} {}", std::string(100, 'A'), std::string(100, 'B'));

    _diagnostics.report(reports::Progress{
        .stage = "linking",
        .details = command,
    });
    EXPECT_EQ(_output.str(), std::format("info[linking]: {}\n", command));

    _output.str("");
    _diagnostics.report(reports::MissingFile{
        .path = command,
    });
    EXPECT_FALSE(_output.str().contains(command));
}

TEST_F(Diagnostics, BlamesTheCompilerForAnInternalError) {
    const utils::InternalError error("The IL is invalid", "Block 'L1' is empty");
    EXPECT_STREQ(error.what(), "The IL is invalid\nBlock 'L1' is empty");

    _diagnostics.report(error.report());

    EXPECT_EQ(_output.str(),
              "bug: The IL is invalid\n"
              "   │ Note: Block 'L1' is empty\n"
              "   │ Help: This is a bug in the compiler, not in your program\n"
              "   ╯\n");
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
