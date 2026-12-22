#include <filesystem>
#include <format>
#include <string>

#include "gtest/gtest.h"

#include "support/command_line.hpp"
#include "support/files.hpp"

using namespace arkoi;

static const std::filesystem::path EXAMPLES = EXAMPLE_PATH;

// Every example prints what the file next to it with the extension .out contains.
class Examples : public test::CommandLineTest, public testing::WithParamInterface<std::filesystem::path> { };

TEST_P(Examples, PrintTheirExpectedOutput) {
    const auto& program = GetParam();

    const auto expected = test::read_file(std::filesystem::path(program).replace_extension(".out"));

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("'{}' {} --run", program.string(), level)), 0) << read("output");
        EXPECT_EQ(read("output"), expected) << level;
    }
}

INSTANTIATE_TEST_SUITE_P(Programs,
                         Examples,
                         testing::ValuesIn(test::collect_files(EXAMPLES, ".ark")),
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
