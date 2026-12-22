#include "support/command_line.hpp"

#include <algorithm>
#include <cstdlib>
#include <format>
#include <sys/wait.h>

#include "support/files.hpp"

using namespace arkoi;

void test::CommandLineTest::SetUp() {
    std::filesystem::create_directories(_directory.path() / "temporary");
}

void test::CommandLineTest::write(const std::filesystem::path& path, const std::string& contents) const {
    write_file(_directory.path() / path, contents);
}

std::string test::CommandLineTest::read(const std::filesystem::path& path) const {
    return read_file(_directory.path() / path);
}

int test::CommandLineTest::run(const std::string& command) const {
    const auto line =
        std::format("cd '{}' && TMPDIR=\"$PWD/temporary\" {} > output 2>&1", _directory.path().string(), command);
    return WEXITSTATUS(std::system(line.c_str()));
}

int test::CommandLineTest::compile(const std::string& arguments) const {
    return run(std::format("'{}' {}", COMPILER_PATH, arguments));
}

std::vector<std::string> test::CommandLineTest::created_files() const {
    std::vector<std::string> files;
    for (const auto& entry : std::filesystem::recursive_directory_iterator(_directory.path())) {
        const auto path = entry.path().lexically_relative(_directory.path()).string();
        if (entry.is_regular_file() && entry.path().extension() != ".ark" && path != "output") {
            files.push_back(path);
        }
    }

    std::ranges::sort(files);
    return files;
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
