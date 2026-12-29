#pragma once

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include <format>
#include <optional>
#include <string>
#include <string_view>
#include <utility>

#include "arkoi_language/utils/utils.hpp"

namespace arkoi::front {
/**
 * @brief The smallest unit of the source code that has a meaning (e.g. an identifier, a keyword or an operator).
 */
class Token final {
public:
    /** @brief The kinds of tokens. */
    enum class Type {
        Indentation, ///< The start of an indented block.
        Dedentation, ///< The end of an indented block.
        Newline,     ///< The end of a line.

        Integer,    ///< An integer literal (e.g. `42` or `0xFF`).
        Floating,   ///< A floating-point literal (e.g. `1.5` or `1e3`).
        Character,  ///< A character literal (e.g. `'a'`).
        Text,       ///< A text literal (e.g. `"Hello"`).
        Identifier, ///< The name of a variable or function.
        Comment,    ///< A comment, which the parser ignores.

        // Keywords
        If,     ///< `if`
        Else,   ///< `else`
        Fun,    ///< `fun`
        Extern, ///< `extern`
        Return, ///< `return`
        U8,     ///< `u8`
        S8,     ///< `s8`
        U16,    ///< `u16`
        S16,    ///< `s16`
        U32,    ///< `u32`
        S32,    ///< `s32`
        U64,    ///< `u64`
        S64,    ///< `s64`
        USize,  ///< `usize`
        SSize,  ///< `ssize`
        F32,    ///< `f32`
        F64,    ///< `f64`
        Bool,   ///< `bool`
        True,   ///< `true`
        False,  ///< `false`
        While,  ///< `while`
        And,    ///< `and`
        Or,     ///< `or`
        Not,    ///< `not`
        Mut,    ///< `mut`
        Auto,   ///< `auto`

        // Special characters and operators
        LParent,         ///< `(`
        RParent,         ///< `)`
        LBracket,        ///< `[`
        RBracket,        ///< `]`
        At,              ///< `@`
        Comma,           ///< `,`
        Plus,            ///< `+`
        Minus,           ///< `-`
        Slash,           ///< `/`
        Asterisk,        ///< `*`
        PlusPercent,     ///< `+%`
        MinusPercent,    ///< `-%`
        AsteriskPercent, ///< `*%`
        GreaterThan,     ///< `>`
        LessThan,        ///< `<`
        EqualSign,       ///< `=`
        GreaterEqual,    ///< `>=`
        LessEqual,       ///< `<=`
        Equal,           ///< `==`
        NotEqual,        ///< `!=`
        Colon,           ///< `:`

        EndOfFile, ///< The end of the source.
        Unknown,   ///< Not used, as the scanner reports unknown characters.
    };

public:
    /**
     * @brief Constructs a `Token`.
     *
     * @param type The type of the token.
     * @param span The span of the token in the source.
     */
    Token(const Type type, pretty_diagnostics::Span span) :
        _span(std::move(span)),
        _type(type) { }

    /** @brief Returns the span of the token in the source. */
    [[nodiscard]] auto& span(this auto& self) { return self._span; }

    /** @brief Returns the type of the token. */
    [[nodiscard]] auto& type(this auto& self) { return self._type; }

    /**
     * @brief Describes the token for an error message, where it was found in the source.
     *
     * @return The description (e.g. "identifier 'foo'").
     */
    [[nodiscard]] std::string describe() const;

    /**
     * @brief Describes a type for an error message, where it was expected in the source.
     *
     * @param type The type to describe.
     * @return The description (e.g. "an identifier").
     */
    [[nodiscard]] static std::string describe_expected(Type type);

    /**
     * @brief Searches the keyword with the given text, which includes the names of the types.
     *
     * @param value The text to look for.
     * @return The type of the keyword, or std::nullopt if it isn't one.
     */
    [[nodiscard]] static std::optional<Type> lookup_keyword(const std::string_view& value);

    /**
     * @brief Searches the operator or special character with the given text.
     *
     * @param value The text to look for.
     * @return The type of the special character, or std::nullopt if it isn't one.
     */
    [[nodiscard]] static std::optional<Type> lookup_special(const std::string_view& value);

private:
    pretty_diagnostics::Span _span;
    Type _type;
};

/**
 * @brief Returns the name of a token type, where keywords are written as in the source.
 *
 * @param type The token type to describe.
 * @return The name of the token type (e.g. `if` or `LParent`).
 */
std::string_view to_string(Token::Type type);

/**
 * @brief Returns a token with its type and span, as the snapshots of the scanner show it.
 *
 * @param token The token to describe.
 * @return The type and the span of the token (e.g. `Token(kind="if", span="Span(...)")`).
 */
std::string to_string(const Token& token);
} // namespace arkoi::front

namespace std {
template <>
struct formatter<arkoi::front::Token::Type> : TextFormatter<arkoi::front::Token::Type> { };

template <>
struct formatter<arkoi::front::Token> : TextFormatter<arkoi::front::Token> { };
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
