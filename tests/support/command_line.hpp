#pragma once

#include <filesystem>
#include <string>
#include <vector>

#include "support/temporary_directory.hpp"

namespace arkoi::test {
/**
 * @brief Runs the real compiler in the directory of the test, where everything it prints is written to `output`.
 *
 * The temporary files of the compiler go to the subdirectory `temporary`, so the tests can check that none are left.
 */
class CommandLineTest : public TemporaryDirectoryTest {
protected:
    /** @brief Creates the directory for the temporary files of the compiler. */
    void SetUp() override;

    /**
     * @brief Writes a file into the directory of the test.
     *
     * @param path The file, relative to the directory of the test.
     * @param contents The text to write into it.
     */
    void write(const std::filesystem::path& path, const std::string& contents) const;

    /**
     * @brief Reads a file from the directory of the test.
     *
     * @param path The file, relative to the directory of the test.
     * @return The contents of the file, which are empty if it doesn't exist.
     */
    [[nodiscard]] std::string read(const std::filesystem::path& path) const;

    /**
     * @brief Runs a command of the shell in the directory of the test.
     *
     * @param command The command to run.
     * @return The exit code of the command.
     */
    [[nodiscard]] int run(const std::string& command) const;

    /**
     * @brief Runs the compiler in the directory of the test.
     *
     * @param arguments The arguments of the compiler, as they would be written in the shell.
     * @return The exit code of the compiler.
     */
    [[nodiscard]] int compile(const std::string& arguments) const;

    /**
     * @brief Returns the files that the compiler created, without the sources and `output`.
     *
     * @return The paths relative to the directory of the test, which are sorted.
     */
    [[nodiscard]] std::vector<std::string> created_files() const;
};
} // namespace arkoi::test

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
