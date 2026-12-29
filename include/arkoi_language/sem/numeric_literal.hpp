#pragma once

#include <cstdint>
#include <optional>
#include <variant>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/front/token.hpp"
#include "arkoi_language/sem/type.hpp"
#include "arkoi_language/utils/reports.hpp"

namespace arkoi::sem {
/** @brief The base that a numeric literal is written in, where the value is the base itself. */
enum class NumericBase : uint8_t {
    Binary = 2,
    Octal = 8,
    Decimal = 10,
    Hex = 16,
};

/**
 * @brief The exact value of an integer literal.
 *
 * The magnitude and the sign are stored separately, so both the maximum of `u64` and the minimum of `s64` can be
 * represented. A character literal (e.g. `'a'`) is an integer as well, which is marked by `character`.
 */
struct ResolvedInteger final {
    uint64_t magnitude;
    NumericBase base;
    bool negative;
    bool character;
};

/** @brief The value of a floating-point literal, which is more precise than any type of the language. */
struct ResolvedFloating final {
    long double value;
};

/** @brief The value of a numeric literal, which is independent of the type that it gets. */
using ResolvedNumeric = std::variant<ResolvedInteger, ResolvedFloating>;

/**
 * @brief Parses a numeric literal without choosing its type.
 *
 * @param node The literal to parse.
 * @return The value of the literal.
 * @throws utils::Error<reports::NumericLiteralOutOfRange> If an integer doesn't fit into 64 bits, or if a
 * floating-point value is too large or too small.
 * @throws utils::InternalError If the literal isn't a number.
 */
[[nodiscard]] ResolvedNumeric parse_numeric(const ast::Immediate& node);

/**
 * @brief Chooses the type of a literal if nothing else determines it.
 *
 * An integer gets `s32`, a character `u8` and a floating-point literal `f64`. The literal doesn't have to fit, so
 * the result must be checked with `fits_numeric_type`.
 *
 * @param resolved The value of the literal.
 * @return The default type of the literal.
 */
[[nodiscard]] Type infer_default_numeric_type(const ResolvedNumeric& resolved);

/**
 * @brief Chooses the smallest of `s32`, `s64` and `u64` that holds an integer literal.
 *
 * It's the type that is suggested for an integer that doesn't fit into its default type.
 *
 * @param resolved The value of the literal.
 * @return The smallest type, or nothing for a character, a floating-point literal or an integer that none holds.
 */
[[nodiscard]] std::optional<Type> smallest_integer_type(const ResolvedNumeric& resolved);

/**
 * @brief Checks if a type can represent the value of a literal.
 *
 * An integer also fits into a floating-point type, where it can lose precision. A floating-point literal never fits
 * into an integer type, and nothing fits into a boolean.
 *
 * @param value The value of the literal.
 * @param target The type to check.
 * @return True if the literal can have this type.
 */
[[nodiscard]] bool fits_numeric_type(const ResolvedNumeric& value, const Type& target);

/**
 * @brief Describes why a type can't represent a literal, after `fits_numeric_type` has rejected it.
 *
 * @param literal The token of the literal.
 * @param value The value of the literal.
 * @param target The type that can't represent the literal.
 * @return The report for the literal.
 */
[[nodiscard]] reports::NumericLiteralNotRepresentable
describe_not_representable(const front::Token& literal, const ResolvedNumeric& value, const Type& target);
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
