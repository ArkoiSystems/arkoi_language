#pragma once

#include <gtest/gtest.h>

#include <filesystem>
#include <string>

#define EXPECT_SNAPSHOT_EQ(name, path, actual) expect_snapshot_eq(name, path, actual);

/**
 * @brief Compares a text with its snapshot, or saves it as the new one if the tests were built with `UPDATE_SNAPSHOTS`.
 *
 * @param name The name of the snapshot for the messages.
 * @param path The file that contains the snapshot.
 * @param actual The text to compare.
 */
void expect_snapshot_eq(const std::string& name, const std::filesystem::path& path, const std::string& actual);

/** @brief A file with the expected output of a test. */
class Snapshot final {
public:
    /**
     * @brief Constructs a `Snapshot`, where the file isn't read yet.
     *
     * @param name The name of the snapshot for the messages.
     * @param path The file that contains the snapshot.
     */
    Snapshot(std::string name, std::filesystem::path path) :
        _path(std::move(path)),
        _name(std::move(name)) { }

    /**
     * @brief Writes a text to the file, whose directory is created if it doesn't exist.
     *
     * @param data The text to write.
     * @throws std::runtime_error If the file can't be opened.
     */
    void save(const std::string& data) const;

    /**
     * @brief Reads the file.
     *
     * @return The content of the file.
     * @throws std::runtime_error If the file can't be opened.
     */
    [[nodiscard]] std::string load() const;

    /** @brief Returns the path of the file. */
    [[nodiscard]] auto& path(this auto& self) { return self._path; }

    /** @brief Returns the name of the snapshot. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

private:
    std::filesystem::path _path;
    std::string _name;
};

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
