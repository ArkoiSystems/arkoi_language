#pragma once

#include <filesystem>
#include <string>
#include <string_view>
#include <vector>

#include "gtest/gtest.h"

namespace arkoi::test {
/**
 * @brief Collects the files with an extension in a directory and its subdirectories.
 *
 * @param directory The directory to search.
 * @param extension The extension of the files, including the dot (e.g. `.ark`).
 * @return The paths of the files, which are sorted so that the order of the tests stays the same.
 */
[[nodiscard]] std::vector<std::filesystem::path> collect_files(const std::filesystem::path& directory,
                                                               std::string_view extension);

/**
 * @brief Returns the name of a test that belongs to a file, as GoogleTest only accepts letters, digits and underscores.
 *
 * @param path The file of the test.
 * @return The name of the file without its extension, where every other character is an underscore (e.g.
 *         `02_keywords` for `02-keywords.ark`).
 */
[[nodiscard]] std::string test_name(const std::filesystem::path& path);

/**
 * @brief Returns the name of a test whose parameter is a file, as `INSTANTIATE_TEST_SUITE_P` expects it.
 *
 * @param info The parameter of the test, which is the file.
 * @return The name that `test_name()` returns for the file.
 */
[[nodiscard]] std::string file_test_name(const testing::TestParamInfo<std::filesystem::path>& info);

/**
 * @brief Reads a whole file.
 *
 * @param path The file to read.
 * @return The contents of the file, which are empty if it can't be read.
 */
[[nodiscard]] std::string read_file(const std::filesystem::path& path);

/**
 * @brief Writes a file, whose directory is created if it doesn't exist.
 *
 * @param path The file to write.
 * @param contents The text to write into it.
 */
void write_file(const std::filesystem::path& path, const std::string& contents);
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
