#include <filesystem>
#include <format>
#include <string>

#include "gtest/gtest.h"

#include "support/command_line.hpp"

using namespace arkoi;

static const std::filesystem::path C_INTEROP = std::filesystem::path(TEST_PATH) / "arkoi_language/e2e/c_interop";

// Arkoi calls functions of C and C calls functions of Arkoi, where both are linked by the C compiler.
class CInterop : public test::CommandLineTest { };

TEST_F(CInterop, CallsFunctionsOfC) {
    const auto program = (C_INTEROP / "c_functions.ark").string();

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("'{}' {} -lm --run", program, level)), 0) << read("output");
        EXPECT_EQ(read("output"), "Hi\n") << level;
    }
}

// C reads the bytes of each text up to its zero byte, as UTF-8 and with the escape sequences replaced.
TEST_F(CInterop, PassesTextsToC) {
    const auto program = (C_INTEROP / "texts.ark").string();

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("'{}' {} --run", program, level)), 0) << read("output");
        EXPECT_EQ(read("output"), "Hello world\nTab\tquote \" backslash \\\nHallo\nGrüße\n") << level;
    }
}

TEST_F(CInterop, LinksWithAProgramInC) {
    const auto library = (C_INTEROP / "library.ark").string();
    const auto program = (C_INTEROP / "main.c").string();

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("'{}' {} --assemble-only --output library.o", library, level)), 0) << level;
        EXPECT_EQ(run(std::format("cc '{}' library.o -o program", program)), 0) << read("output");
        EXPECT_EQ(run("./program"), 0) << level;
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
