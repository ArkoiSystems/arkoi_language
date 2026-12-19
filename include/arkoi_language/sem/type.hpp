#pragma once

#include <cstdint>
#include <variant>

#include "arkoi_language/utils/size.hpp"

namespace arkoi::sem {
/** @brief The type of signed and unsigned integers. */
class Integral final {
public:
    /**
     * @brief Constructs an `Integral`.
     *
     * @param size The size of the integer.
     * @param sign True if the integer is signed.
     */
    constexpr Integral(const Size size, const bool sign) :
        _size(size),
        _sign(sign) { }

    /** @brief Returns the size of the integer. */
    [[nodiscard]] Size size() const { return _size; }

    /**
     * @brief Checks if two integer types have the same size and signedness.
     *
     * @param other The type to compare with.
     * @return True if the types are equal.
     */
    bool operator==(const Integral& other) const;

    /**
     * @brief Checks if two integer types differ in their size or signedness.
     *
     * @param other The type to compare with.
     * @return True if the types differ.
     */
    bool operator!=(const Integral& other) const;

    /** @brief Returns the largest value that the type can represent. */
    [[nodiscard]] uint64_t max() const;

    /** @brief Returns whether the integer is signed. */
    [[nodiscard]] auto sign(this auto& self) { return self._sign; }

private:
    Size _size;
    bool _sign;
};

/** @brief The type of floating-point numbers. */
class Floating final {
public:
    /**
     * @brief Constructs a `Floating`.
     *
     * @param size The size of the number, which is `DWORD` for `f32` and `QWORD` for `f64`.
     */
    constexpr explicit Floating(const Size size) :
        _size(size) { }

    /** @brief Returns the size of the number. */
    [[nodiscard]] Size size() const { return _size; }

    /**
     * @brief Checks if two floating-point types have the same size.
     *
     * @param other The type to compare with.
     * @return True if the types are equal.
     */
    bool operator==(const Floating& other) const;

    /**
     * @brief Checks if two floating-point types differ in their size.
     *
     * @param other The type to compare with.
     * @return True if the types differ.
     */
    bool operator!=(const Floating& other) const;

private:
    Size _size;
};

/** @brief The type of boolean values. */
class Boolean final {
public:
    /** @brief Returns the size of a boolean, which is always a single byte. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] Size size() const { return Size::BYTE; }

    /**
     * @brief Compares two boolean types, which are always equal.
     *
     * @param other The type to compare with.
     * @return Always true.
     */
    bool operator==(const Boolean& other) const;

    /**
     * @brief Compares two boolean types, which never differ.
     *
     * @param other The type to compare with.
     * @return Always false.
     */
    bool operator!=(const Boolean& other) const;
};

/** @brief Any type of the language. */
struct Type final : std::variant<Integral, Floating, Boolean> {
    using variant::variant;

    /** @brief Returns the size of the type. */
    [[nodiscard]] Size size() const;

    /** @brief Returns whether the type is an integer or a floating-point number. */
    [[nodiscard]] bool is_arithmetic() const;
};

static constexpr Integral U8_TYPE(Size::BYTE, false);
static constexpr Integral S8_TYPE(Size::BYTE, true);
static constexpr Integral U16_TYPE(Size::WORD, false);
static constexpr Integral S16_TYPE(Size::WORD, true);
static constexpr Integral U32_TYPE(Size::DWORD, false);
static constexpr Integral S32_TYPE(Size::DWORD, true);
static constexpr Integral U64_TYPE(Size::QWORD, false);
static constexpr Integral S64_TYPE(Size::QWORD, true);
static constexpr Integral USIZE_TYPE(Size::QWORD, false);
static constexpr Integral SSIZE_TYPE(Size::QWORD, true);
static constexpr Floating F32_TYPE(Size::DWORD);
static constexpr Floating F64_TYPE(Size::QWORD);
static constexpr Boolean BOOL_TYPE{ };

/**
 * @brief Prints the name of an integer type (e.g. `u32`).
 *
 * @param os The stream to print to.
 * @param type The type to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Integral& type);

/**
 * @brief Prints the name of a floating-point type (e.g. `f64`).
 *
 * @param os The stream to print to.
 * @param type The type to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Floating& type);

/**
 * @brief Prints the name of the boolean type, which is `bool`.
 *
 * @param os The stream to print to.
 * @param type The type to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Boolean& type);

/**
 * @brief Prints the name of a type.
 *
 * @param os The stream to print to.
 * @param type The type to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Type& type);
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
