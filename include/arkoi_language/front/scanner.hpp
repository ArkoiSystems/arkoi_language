#pragma once

#include <functional>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

#include "arkoi_language/front/token.hpp"
#include "arkoi_language/utils/diagnostics.hpp"

namespace arkoi::front {
/**
 * @brief Splits the source code into tokens.
 *
 * Blocks are recognized by their indentation, which becomes an `Indentation` token at the start of a block and a
 * `Dedentation` token at its end.
 */
class Scanner final {
public:
    /**
     * @brief Constructs a `Scanner`.
     *
     * @param source The source to scan.
     * @param diagnostics The sink that receives all errors.
     */
    Scanner(const std::shared_ptr<pretty_diagnostics::Source>& source,
            pretty_diagnostics::DiagnosticSink& diagnostics) :
        _source(source),
        _diagnostics(diagnostics) { }

    /**
     * @brief Scans the whole source.
     *
     * After an invalid character, the scanner continues with the next one, so all errors of the source are reported at
     * once. Lines that only consist of whitespace don't create any tokens, and a comment on its own line only creates a
     * `Comment`, independent of its indentation.
     *
     * @return The tokens, which always end with an `EndOfFile`.
     */
    [[nodiscard]] std::vector<Token> tokenize();

private:
    /**
     * @brief Scans the next token of the current line.
     *
     * The caller has to skip the whitespace before the token.
     *
     * @return The scanned token.
     */
    [[nodiscard]] Token _next_token();

    /**
     * @brief Scans a comment, which starts with `#` and reaches until the end of the line.
     *
     * @return A `Comment` token.
     */
    [[nodiscard]] Token _lex_comment();

    /**
     * @brief Scans an identifier or a keyword.
     *
     * @return An `Identifier` token, or the token of the keyword.
     */
    [[nodiscard]] Token _lex_identifier();

    /**
     * @brief Scans an integer or a floating point literal.
     *
     * Integers can be decimal, hexadecimal (`0x`), octal (`0o`) or binary (`0b`), and floating point literals decimal
     * or hexadecimal. The digits can be separated by single underscores (e.g. `1_000`).
     *
     * A leading sign is part of the literal. Without a digit directly behind it, the sign is a token of its own.
     *
     * @return A `Numeric`, `Plus` or `Minus` token.
     * @throws utils::Error<reports::UnexpectedChar> If there is another character where a digit is required.
     * @throws utils::Error<reports::UnexpectedEndOfLine> If the line ends where a digit is required.
     */
    [[nodiscard]] Token _lex_numeric();

    /**
     * @brief Scans a character literal (e.g. `'a'` or `'\n'`).
     *
     * An invalid literal is reported as a whole and still returned as a token, so the parser doesn't report any
     * follow-up errors.
     *
     * @return A `Numeric` token, as a character is a number.
     */
    [[nodiscard]] Token _lex_char();

    /**
     * @brief Scans a text literal (e.g. `"Hello\n"`), which ends at its closing quote on the same line.
     *
     * Every character of the source can be part of the text, except for a zero byte, as C would end the text there.
     * Each invalid escape sequence and zero byte is reported where it is, and the literal is still returned as a token,
     * so the parser doesn't report any follow-up errors.
     *
     * @return A `Text` token.
     */
    [[nodiscard]] Token _lex_text();

    /**
     * @brief Scans an operator or another special character, where the longest match wins (e.g. `<=` over `<`).
     *
     * @return The token of the special character.
     * @throws utils::Error<reports::UnknownChar> If no token starts with the current character.
     */
    [[nodiscard]] Token _lex_special();

    /**
     * @brief Returns the current character without consuming it.
     *
     * @return The current character.
     * @throws utils::InternalError If the end of the line is reached.
     */
    [[nodiscard]] char _current_char() const;

    /**
     * @brief Checks if the end of the current line is reached.
     *
     * @return True if there are no characters left in the line.
     */
    [[nodiscard]] bool _is_eol() const;

    /**
     * @brief Returns the location of the current character in the source.
     *
     * @return The current location.
     */
    [[nodiscard]] pretty_diagnostics::Location _current_location() const;

    /**
     * @brief Returns the span of the current character, or of the position behind the line at its end.
     *
     * @return The span, which is one column wide.
     */
    [[nodiscard]] pretty_diagnostics::Span _current_span() const;

    /**
     * @brief Returns the next characters of the current line without consuming them.
     *
     * @param count The number of characters.
     * @return Exactly `count` characters, or std::nullopt if the line has fewer left.
     */
    [[nodiscard]] std::optional<std::string_view> _peek(size_t count) const;

    /**
     * @brief Skips characters of the current line, without checking where the line ends.
     *
     * @param count The number of characters to skip.
     */
    void _next(size_t count);

    /**
     * @brief Consumes the current character, which must be the expected one.
     *
     * @param expected The required character.
     * @throws utils::Error<reports::UnexpectedChar> If there is another character.
     * @throws utils::Error<reports::UnexpectedEndOfLine> If the end of the line is reached.
     */
    void _consume(char expected);

    /**
     * @brief Consumes the current character, which must fulfill a predicate.
     *
     * @param predicate Decides whether the character is valid.
     * @param expected The description of the valid characters for the error message.
     * @return The consumed character.
     * @throws utils::Error<reports::UnexpectedChar> If the predicate rejects the character.
     * @throws utils::Error<reports::UnexpectedEndOfLine> If the end of the line is reached.
     */
    char _consume(const std::function<bool(char)>& predicate, std::string_view expected);

    /**
     * @brief Throws the error for the current position, where something else was expected.
     *
     * @param expected The description of what was expected.
     * @throws utils::Error<reports::UnexpectedChar> If there is another character.
     * @throws utils::Error<reports::UnexpectedEndOfLine> If the end of the line is reached.
     */
    [[noreturn]] void _throw_unexpected(const std::string& expected) const;

    /**
     * @brief Consumes the current character if it's the expected one.
     *
     * @param expected The character to look for.
     * @return True if the character was consumed.
     */
    [[nodiscard]] bool _try_consume(char expected);

    /**
     * @brief Consumes the current character if it fulfills a predicate.
     *
     * @param predicate Decides whether the character gets consumed.
     * @return The consumed character, or std::nullopt if the predicate rejects it or the end of the line is reached.
     */
    [[nodiscard]] std::optional<char> _try_consume(const std::function<bool(char)>& predicate);

    /**
     * @brief Counts the spaces at the start of a line, where tabs don't count.
     *
     * @param line The line to check.
     * @return The number of leading spaces.
     */
    [[nodiscard]] static size_t _leading_spaces(const std::string& line);

    /**
     * @brief Checks if a token can be the end of an operand.
     *
     * A `+` or `-` behind such a token is a binary operator, otherwise it's the sign of a literal (e.g. `x-1` and `x =
     * -1`).
     *
     * @param type The type of the previous token, or std::nullopt if there is none.
     * @return True if an operand can end with this token.
     */
    [[nodiscard]] static bool _ends_operand(const std::optional<Token::Type>& type);

public:
    /**
     * @brief Checks if a character is a decimal digit.
     *
     * @param input The character to check.
     * @return True if it's a decimal digit.
     */
    [[nodiscard]] static bool is_dec(char input);

    /**
     * @brief Checks if an identifier can start with a character, which is a letter or an underscore.
     *
     * @param input The character to check.
     * @return True if an identifier can start with it.
     */
    [[nodiscard]] static bool is_ident_start(char input);

    /**
     * @brief Checks if a character can follow the first one of an identifier, which is a letter, a digit or an
     * underscore.
     *
     * @param input The character to check.
     * @return True if it can be part of an identifier.
     */
    [[nodiscard]] static bool is_ident_inner(char input);

    /**
     * @brief Checks if a character belongs to ASCII.
     *
     * @param input The character to check.
     * @return True if it's an ASCII character.
     */
    [[nodiscard]] static bool is_ascii(char input);

    /**
     * @brief Checks if a character is whitespace, which includes tabs and carriage returns.
     *
     * @param input The character to check.
     * @return True if it's whitespace.
     */
    [[nodiscard]] static bool is_space(char input);

    /**
     * @brief Checks if a character is a hexadecimal digit in lower or upper case.
     *
     * @param input The character to check.
     * @return True if it's a hexadecimal digit.
     */
    [[nodiscard]] static bool is_hex(char input);

    /**
     * @brief Checks if a character marks a hexadecimal literal, which is the `x` or `X` in `0x1F`.
     *
     * @param input The character to check.
     * @return True if it's a hexadecimal marker.
     */
    [[nodiscard]] static bool is_hex_marker(char input);

    /**
     * @brief Checks if a character starts the exponent of a hexadecimal literal, which is the `p` or `P` in `0x1p4`.
     *
     * @param input The character to check.
     * @return True if it starts a hexadecimal exponent.
     */
    [[nodiscard]] static bool is_hex_expo_marker(char input);

    /**
     * @brief Checks if a character is a binary digit.
     *
     * @param input The character to check.
     * @return True if it's a binary digit.
     */
    [[nodiscard]] static bool is_bin(char input);

    /**
     * @brief Checks if a character marks a binary literal, which is the `b` or `B` in `0b101`.
     *
     * @param input The character to check.
     * @return True if it's a binary marker.
     */
    [[nodiscard]] static bool is_bin_marker(char input);

    /**
     * @brief Checks if a character is an octal digit.
     *
     * @param input The character to check.
     * @return True if it's an octal digit.
     */
    [[nodiscard]] static bool is_oct(char input);

    /**
     * @brief Checks if a character marks an octal literal, which is the `o` or `O` in `0o17`.
     *
     * @param input The character to check.
     * @return True if it's an octal marker.
     */
    [[nodiscard]] static bool is_oct_marker(char input);

    /**
     * @brief Checks if a character starts the exponent of a decimal literal, which is the `e` or `E` in `1e9`.
     *
     * @param input The character to check.
     * @return True if it starts a decimal exponent.
     */
    [[nodiscard]] static bool is_expo_marker(char input);

    /**
     * @brief Checks if a character is a `+` or `-`.
     *
     * @param input The character to check.
     * @return True if it's a sign.
     */
    [[nodiscard]] static bool is_sign(char input);

    /**
     * @brief Checks if a character starts an escape sequence, which is the backslash.
     *
     * @param input The character to check.
     * @return True if it starts an escape sequence.
     */
    [[nodiscard]] static bool is_escape_marker(char input);

    /**
     * @brief Checks if a character completes an escape sequence (e.g. the `n` in `\n`).
     *
     * @param input The character behind the backslash.
     * @return True if the escape sequence exists.
     */
    [[nodiscard]] static bool is_escape(char input);

    /**
     * @brief Checks if a character can be used in a character literal without being escaped.
     *
     * This applies to all ASCII characters except the quote and the backslash.
     *
     * @param input The character to check.
     * @return True if it doesn't have to be escaped.
     */
    [[nodiscard]] static bool is_char_content(char input);

    /**
     * @brief Returns the character that an escape sequence stands for.
     *
     * @param input The character behind the backslash (e.g. the `n` in `\n`).
     * @return The character, or std::nullopt if the escape sequence doesn't exist.
     */
    [[nodiscard]] static std::optional<char> unescape(char input);

    /**
     * @brief Returns the bytes of a character or text literal that the scanner accepted.
     *
     * @param literal The literal as it is written in the source, including its quotes (e.g. `'\n'` or `"a\n"`).
     * @return The content without its quotes, where each escape sequence is replaced by its character.
     * @throws utils::InternalError If the literal contains an escape sequence that the scanner wouldn't accept.
     */
    [[nodiscard]] static std::string unescape_text(std::string_view literal);

private:
    std::shared_ptr<pretty_diagnostics::Source> _source;
    pretty_diagnostics::DiagnosticSink& _diagnostics;

    std::optional<Token::Type> _previous_type;
    std::string _current_line;
    size_t _indentation{ };
    size_t _line_start{ };
    size_t _row{ };
    size_t _column{ };
};

} // namespace arkoi::front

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
