#pragma once

#include <format>
#include <string_view>

#include "arkoi_language/utils/utils.hpp"

namespace arkoi {
/** @brief The size of a type or a register, where the value is the number of bytes. */
enum class Size : size_t {
    BYTE = 1,  ///< 1 byte or 8 bits.
    WORD = 2,  ///< 2 bytes or 16 bits.
    DWORD = 4, ///< 4 bytes or 32 bits.
    QWORD = 8, ///< 8 bytes or 64 bits.
};

/**
 * @brief Converts a size to its number of bytes.
 *
 * @param size The size to convert.
 * @return The number of bytes.
 */
size_t size_to_bytes(const Size& size);

/**
 * @brief Converts a size to its number of bits.
 *
 * @param size The size to convert.
 * @return The number of bits.
 */
size_t size_to_bits(const Size& size);

/**
 * @brief Returns the name of a size, as the assembly writes it in front of `PTR`.
 *
 * @param size The size to describe.
 * @return The name of the size (e.g. `DWORD`).
 */
std::string_view to_string(Size size);
} // namespace arkoi

namespace std {
template <>
struct formatter<arkoi::Size> : TextFormatter<arkoi::Size> { };
} // namespace std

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
