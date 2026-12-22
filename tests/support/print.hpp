#pragma once

#include <format>
#include <ostream>

// GoogleTest only finds these functions under the name PrintTo
// NOLINTBEGIN(readability-identifier-naming)

namespace arkoi {
/**
 * @brief Shows a value in the message of a failed check.
 *
 * GoogleTest looks for a `PrintTo()` in the namespace of the value's type, so every namespace with formatted types has
 * one like this.
 *
 * @tparam Type The type of the value, which must have a `std::formatter`.
 * @param value The value to show.
 * @param os The stream of the message.
 */
template <typename Type>
    requires std::formattable<Type, char>
void PrintTo(const Type& value, std::ostream* os) {
    *os << std::format("{}", value);
}
} // namespace arkoi

namespace arkoi::front {
/** @brief Shows a value in the message of a failed check, see `arkoi::PrintTo`. */
template <typename Type>
    requires std::formattable<Type, char>
void PrintTo(const Type& value, std::ostream* os) {
    *os << std::format("{}", value);
}
} // namespace arkoi::front

namespace arkoi::sem {
/** @brief Shows a value in the message of a failed check, see `arkoi::PrintTo`. */
template <typename Type>
    requires std::formattable<Type, char>
void PrintTo(const Type& value, std::ostream* os) {
    *os << std::format("{}", value);
}
} // namespace arkoi::sem

namespace arkoi::il {
/** @brief Shows a value in the message of a failed check, see `arkoi::PrintTo`. */
template <typename Type>
    requires std::formattable<Type, char>
void PrintTo(const Type& value, std::ostream* os) {
    *os << std::format("{}", value);
}
} // namespace arkoi::il

namespace arkoi::x86_64 {
/** @brief Shows a value in the message of a failed check, see `arkoi::PrintTo`. */
template <typename Type>
    requires std::formattable<Type, char>
void PrintTo(const Type& value, std::ostream* os) {
    *os << std::format("{}", value);
}
} // namespace arkoi::x86_64

// NOLINTEND(readability-identifier-naming)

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
