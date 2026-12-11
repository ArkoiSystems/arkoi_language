#pragma once

#include <cstdint>
#include <variant>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/front/token.hpp"
#include "arkoi_language/sem/symbol_table.hpp"
#include "arkoi_language/sem/type.hpp"

namespace arkoi::sem {

enum class NumericBase : std::uint8_t {
    Binary  = 2,
    Octal   = 8,
    Decimal = 10,
    Hex     = 16,
};

/**
 * @brief Represents the exact magnitude and sign of an integral literal.
 *
 * Storing the magnitude separately allows the full `u64` range and the
 * magnitude of `s64`'s minimum value to be represented without overflow.
 */
struct ResolvedInteger {
    uint64_t magnitude; ///< Absolute value of the literal.
    NumericBase base;   ///< The base (dec, hex, oct, bin) of the literal.
    bool negative;      ///< Whether the source literal has a negative sign.
    bool character;     ///< Whether the literal was written as a character (e.g. `'a'`).
};

/**
 * @brief Represents a parsed floating-point literal.
 */
struct ResolvedFloating {
    long double value; ///< Parsed value with sufficient precision for type checks.
};

/**
 * @brief A parsed numeric literal independent of its final semantic type.
 */
using ResolvedNumeric = std::variant<ResolvedInteger, ResolvedFloating>;

/**
 * @brief Parses a numeric immediate without assigning a semantic type.
 *
 * Character literals (e.g. `'a'`) are parsed as integral literals.
 *
 * @param node The numeric immediate to parse.
 * @return The exact integral representation or parsed floating-point value.
 * @throws NumericLiteralOutOfRange If the literal exceeds the supported range.
 */
[[nodiscard]] ResolvedNumeric parse_numeric(const ast::Immediate& node);

/**
 * @brief Infers the default semantic type for a parsed literal.
 *
 * Integral literals use the smallest signed type through `s64`. A positive
 * integral literal uses `u64` only when its value exceeds the `s64` range.
 * Character literals default to `u8` and floating-point literals to `f64`.
 *
 * The returned type is not guaranteed to represent the literal (e.g. a
 * negative literal below the `s64` minimum), thus the result must still be
 * checked with `fits_numeric_type`.
 *
 * @param value The parsed numeric literal.
 * @return The semantic type selected by the default literal rules.
 */
[[nodiscard]] Type infer_default_numeric_type(const ResolvedNumeric& value);

/**
 * @brief Checks whether a parsed literal is representable by a target type.
 *
 * The check uses the literal value rather than only its inferred fallback type,
 * allowing differently signed targets when the concrete value is in range.
 *
 * @param value The parsed numeric literal.
 * @param target The candidate semantic type.
 * @return True when the literal can be represented by target.
 */
[[nodiscard]] bool fits_numeric_type(const ResolvedNumeric& value, const Type& target);

/**
 * @brief Semantic error indicating a numeric literal that exceeds the range
 *        supported by the compiler (64-bit integers, extended floating-point).
 */
class NumericLiteralOutOfRange final : public SemanticError {
public:
    /**
     * @brief Constructs a `NumericLiteralOutOfRange` error.
     *
     * @param literal The token of the offending numeric literal.
     * @param reason A short explanation of the exceeded range.
     */
    NumericLiteralOutOfRange(const front::Token& literal, const std::string& reason);
};

/**
 * @brief Semantic error indicating a numeric literal whose value cannot be
 *        represented by the type it resolved to.
 */
class NumericLiteralNotRepresentable final : public SemanticError {
public:
    /**
     * @brief Constructs a `NumericLiteralNotRepresentable` error.
     *
     * @param literal The token of the offending numeric literal.
     * @param value The parsed value of the literal.
     * @param target The type the literal could not be represented by.
     */
    NumericLiteralNotRepresentable(const front::Token& literal, const ResolvedNumeric& value, const Type& target);
};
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
