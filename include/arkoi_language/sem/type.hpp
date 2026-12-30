#pragma once

#include <cstdint>
#include <format>
#include <memory>
#include <optional>
#include <string_view>
#include <variant>

#include "arkoi_language/utils/size.hpp"
#include "arkoi_language/utils/utils.hpp"

namespace arkoi::sem {
struct Type;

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

    /** @brief Returns the smallest value that the type can represent, which is 0 for an unsigned type. */
    [[nodiscard]] int64_t min() const;

    /** @brief Returns the number of binary digits of a value, without its sign (e.g. 7 for `s8`). */
    [[nodiscard]] int digits() const;

    /**
     * @brief Returns the smallest signed integer that can represent every value of this one (e.g. `s16` for `u8`).
     *
     * @return The type itself if it's signed, and nothing for `u64`, as no signed integer holds all of its values.
     */
    [[nodiscard]] std::optional<Integral> smallest_signed_holder() const;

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

    /**
     * @brief Returns the number of binary digits that a value keeps exactly (e.g. 24 for `f32`), so every integer with
     * at most as many digits can be represented.
     */
    [[nodiscard]] int digits() const;

    /** @brief Returns the exponent of the first power of two that is too large to be finite (e.g. 128 for `f32`). */
    [[nodiscard]] int max_exponent() const;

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

/** @brief The type of an address, which knows the type of the value it points to (e.g. `*u8` for a text of C). */
class Pointer final {
public:
    /**
     * @brief Constructs the type of a pointer to values of another type.
     *
     * @param pointee The type of the values the pointer points to.
     */
    explicit Pointer(const Type& pointee);

    /** @brief Returns the size of a pointer, which is always a quad word on x86-64. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] Size size() const { return Size::QWORD; }

    /** @brief Returns the type of the values the pointer points to. */
    [[nodiscard]] const Type& pointee() const { return *_pointee; }

    /**
     * @brief Compares two pointer types by the types they point to.
     *
     * @param other The type to compare with.
     * @return True if both point to the same type.
     */
    bool operator==(const Pointer& other) const;

    /**
     * @brief Compares two pointer types by the types they point to.
     *
     * @param other The type to compare with.
     * @return True if they point to different types.
     */
    bool operator!=(const Pointer& other) const;

private:
    std::shared_ptr<const Type> _pointee;
};

/** @brief Any type of the language. */
struct Type final : std::variant<Integral, Floating, Boolean, Pointer> {
    using variant::variant;

    /** @brief Returns the size of the type. */
    [[nodiscard]] Size size() const;

    /** @brief Returns whether the type is an integer or a floating-point number. */
    [[nodiscard]] bool is_arithmetic() const;

    /** @brief Returns whether the type is a number or a boolean, which can be converted into each other. */
    [[nodiscard]] bool is_scalar() const;

    /** @brief Returns whether the type has negative values, which signed integers and floating-point numbers have. */
    [[nodiscard]] bool is_signed() const;

    /**
     * @brief Checks if the type can represent every value of another one, so a conversion to it loses nothing.
     *
     * @param other The type whose values are converted.
     * @return True if no value of the other type is lost.
     */
    [[nodiscard]] bool holds_all_values_of(const Type& other) const;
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
 * @brief Returns the name of an integer type, without the `@` that the source puts in front of it.
 *
 * @param type The type to describe.
 * @return The name of the type (e.g. `u32`).
 */
std::string to_string(const Integral& type);

/**
 * @brief Returns the name of a floating-point type, without the `@` that the source puts in front of it.
 *
 * @param type The type to describe.
 * @return The name of the type (e.g. `f64`).
 */
std::string to_string(const Floating& type);

/**
 * @brief Returns the name of the boolean type, without the `@` that the source puts in front of it.
 *
 * @param type The type to describe.
 * @return The name of the type, which is always `bool`.
 */
std::string_view to_string(const Boolean& type);

/**
 * @brief Returns the name of a pointer type, without the `@` that the source puts in front of it.
 *
 * @param type The type to describe.
 * @return The name of the type, which is an asterisk before the type it points to (e.g. `*u8`).
 */
std::string to_string(const Pointer& type);

/**
 * @brief Returns the name of a type, without the `@` that the source puts in front of it.
 *
 * @param type The type to describe.
 * @return The name of the type (e.g. `s32` or `bool`).
 */
std::string to_string(const Type& type);
} // namespace arkoi::sem

namespace std {
template <>
struct formatter<arkoi::sem::Integral> : TextFormatter<arkoi::sem::Integral> { };

template <>
struct formatter<arkoi::sem::Floating> : TextFormatter<arkoi::sem::Floating> { };

template <>
struct formatter<arkoi::sem::Boolean> : TextFormatter<arkoi::sem::Boolean> { };

template <>
struct formatter<arkoi::sem::Pointer> : TextFormatter<arkoi::sem::Pointer> { };

template <>
struct formatter<arkoi::sem::Type> : TextFormatter<arkoi::sem::Type> { };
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
