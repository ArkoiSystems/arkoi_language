#pragma once

#include <optional>
#include <ostream>
#include <string_view>

namespace arkoi::sem {
/** @brief How a function is called, where the rules of each convention depend on the platform. */
enum class CallingConvention {
    Arkoi, ///< The default, whose rules can change with every version of the compiler.
    C,     ///< The convention of C, so that both languages can call each other.
};

/**
 * @brief Searches the calling convention with the given name, as it is written in the source.
 *
 * @param name The name to look for (e.g. "c").
 * @return The calling convention, or std::nullopt if there is none with this name.
 */
[[nodiscard]] std::optional<CallingConvention> lookup_convention(const std::string_view& name);

/**
 * @brief Prints the name of a calling convention, as it is written in the source.
 *
 * @param os The stream to print to.
 * @param convention The calling convention to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, CallingConvention convention);
} // namespace arkoi::sem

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
