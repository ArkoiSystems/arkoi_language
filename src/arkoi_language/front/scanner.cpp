#include "arkoi_language/front/scanner.hpp"

#include <algorithm>
#include <format>
#include <optional>
#include <sstream>
#include <string_view>
#include <tuple>

#include "arkoi_language/utils/reports.hpp"

using namespace pretty_diagnostics;
using namespace arkoi::front;
using namespace arkoi;

static constexpr size_t SPACE_INDENTATION = 4;

static constexpr unsigned char LAST_ASCII_CHARACTER = 127;

static std::string describe_char(const char input) {
    return Scanner::is_ascii(input) ? std::format("character '{}'", input) : "non-ASCII character";
}

static std::optional<std::string> char_literal_error(const std::string_view content) {
    if (content.empty()) {
        return "A character literal can't be empty";
    }

    if (Scanner::is_escape_marker(content.front())) {
        if (content.size() == 2 && Scanner::is_escape(content[1])) {
            return std::nullopt;
        }

        if (content.size() == 2) {
            return std::format("Unknown escape sequence '{}'", content);
        }

        return "Only a single character is allowed";
    }

    if (content.size() == 1 && Scanner::is_char_content(content.front())) {
        return std::nullopt;
    }

    if (!std::ranges::all_of(content, Scanner::is_ascii)) {
        return "Only ASCII characters are allowed";
    }

    return "Only a single character is allowed";
}

static std::optional<std::string> text_escape_error(const char escaped) {
    if (escaped == '0') {
        return "A text can't contain a zero byte, as C would end the text there";
    }

    if (Scanner::is_escape(escaped)) {
        return std::nullopt;
    }

    if (Scanner::is_ascii(escaped)) {
        return std::format("Unknown escape sequence '\\{}'", escaped);
    }

    return "Unknown escape sequence";
}

std::vector<Token> Scanner::tokenize() {
    std::vector<Token> tokens;

    // The end of a block or the file has no characters, thus it's shown behind the last line with a statement
    auto last_line_end = Span(_source, 0, 0);

    std::istringstream stream(_source->contents());
    while (std::getline(stream, _current_line)) {
        // The source doesn't count the carriage return of a Windows line ending to the line
        if (_current_line.ends_with('\r')) {
            _current_line.pop_back();
        }

        _line_start = _source->from_coords(_row, 0).index();

        // Blank lines carry no meaning, thus they must not change the indentation (e.g. inside a block)
        const auto content = std::ranges::find_if_not(_current_line, is_space);
        if (content == _current_line.end()) {
            _row++;
            continue;
        }

        // The same applies to lines that only consist of a comment
        if (*content == '#') {
            _column = _current_line.find('#');
            tokens.push_back(_lex_comment());

            _column = _indentation;
            _row++;
            continue;
        }

        auto leading_spaces = _leading_spaces(_current_line);
        if (leading_spaces % SPACE_INDENTATION != 0) {
            _diagnostics.report(reports::InvalidIndentation{
                .step = SPACE_INDENTATION,
                .got = {
                    .value = std::format("{} space{}", leading_spaces, leading_spaces == 1 ? "" : "s"),
                    .span = { _source, _row, 0, _row, leading_spaces },
                },
            });
            leading_spaces -= leading_spaces % SPACE_INDENTATION;
        }

        while (leading_spaces > _indentation) {
            const auto span = Span(_source,
                                   _source->from_coords(_row, _indentation),
                                   _source->from_coords(_row, _indentation + SPACE_INDENTATION));
            tokens.emplace_back(Token::Type::Indentation, span);

            _indentation += SPACE_INDENTATION;
            _column += SPACE_INDENTATION;
        }

        while (leading_spaces < _indentation) {
            tokens.emplace_back(Token::Type::Dedentation, last_line_end);

            _indentation -= SPACE_INDENTATION;
            _column -= SPACE_INDENTATION;
        }

        while (true) {
            // Skipping the whitespace here also allows trailing whitespace at the end of the line
            while (_try_consume(is_space)) { }
            if (_is_eol()) {
                break;
            }

            try {
                _previous_type = tokens.empty() ? std::nullopt : std::optional(tokens.back().type());

                const auto token = _next_token();
                tokens.push_back(token);
            } catch (const utils::Error<reports::UnexpectedEndOfLine>& error) {
                _diagnostics.report(error.report());
                break;
            } catch (const utils::SourceError& error) {
                _diagnostics.report(error.report());
                _next(1);
            }
        }

        last_line_end = _current_span();
        tokens.emplace_back(Token::Type::Newline, last_line_end);

        _column = _indentation;
        _row++;
    }

    while (_indentation) {
        tokens.emplace_back(Token::Type::Dedentation, last_line_end);

        _indentation -= SPACE_INDENTATION;
    }

    tokens.emplace_back(Token::Type::EndOfFile, last_line_end);

    return tokens;
}

Token Scanner::_next_token() {
    const auto current = _current_char();
    if (is_ident_start(current)) {
        return _lex_identifier();
    }

    // A sign is only part of a numeric literal if it can't be a binary operator (e.g. `x-1`)
    const auto is_signed_numeric = is_sign(current) && !_ends_operand(_previous_type);
    if (is_signed_numeric || is_dec(current)) {
        return _lex_numeric();
    }

    if (current == '\'') {
        return _lex_char();
    }

    if (current == '"') {
        return _lex_text();
    }

    if (current == '#') {
        return _lex_comment();
    }

    return _lex_special();
}

Token Scanner::_lex_comment() {
    const auto start_location = _current_location();

    _consume('#');
    while (!_is_eol()) {
        _next(1);
    }

    return { Token::Type::Comment, { _source, start_location, _current_location() } };
}

Token Scanner::_lex_identifier() {
    const auto start_location = _current_location();

    _consume(is_ident_start, "a letter or '_'");
    while (_try_consume(is_ident_inner)) { }

    const auto span = Span(_source, start_location, _current_location());
    if (auto keyword = Token::lookup_keyword(span.substr())) {
        return { *keyword, span };
    }

    return { Token::Type::Identifier, span };
}

Token Scanner::_lex_numeric() {
    const auto start_location = _current_location();

    if (const auto sign = _try_consume(is_sign)) {
        // Without a directly following digit the sign is a standalone operator (e.g. `- x`)
        if (_is_eol() || !is_dec(_current_char())) {
            const auto type = (*sign == '-') ? Token::Type::Minus : Token::Type::Plus;
            return { type, { _source, start_location, _current_location() } };
        }
    }

    auto consume_digit_tail = [&](const std::function<bool(char)>& predicate, const std::string_view expected) {
        while (!_is_eol()) {
            if (_try_consume(predicate)) {
                continue;
            }

            if (_try_consume('_')) {
                // Reject trailing and repeated separators:
                // 123_ or 123__456
                _consume(predicate, expected);
                continue;
            }

            break;
        }
    };

    const auto consume_digits = [&](const std::function<bool(char)>& predicate, const std::string_view expected) {
        _consume(predicate, expected);
        consume_digit_tail(predicate, expected);
    };

    const auto consumed = _consume(is_dec, "a digit (0-9)");
    if (consumed == '0' && _try_consume(is_hex_marker)) {
        consume_digits(is_hex, "a hexadecimal digit (0-9, a-f or A-F)");

        if (_try_consume('.')) {
            consume_digits(is_hex, "a hexadecimal digit (0-9, a-f or A-F)");
        }

        if (_try_consume(is_hex_expo_marker)) {
            std::ignore = _try_consume(is_sign);
            consume_digits(is_dec, "a digit (0-9)");
        }
    } else if (consumed == '0' && _try_consume(is_bin_marker)) {
        consume_digits(is_bin, "a binary digit (0 or 1)");
    } else if (consumed == '0' && _try_consume(is_oct_marker)) {
        consume_digits(is_oct, "an octal digit (0-7)");
    } else {
        // Already consumed one digits, thus only using consume_digit_tail here.
        consume_digit_tail(is_dec, "a digit (0-9)");

        if (_try_consume('.')) {
            consume_digits(is_dec, "a digit (0-9)");
        }

        if (_try_consume(is_expo_marker)) {
            std::ignore = _try_consume(is_sign);
            consume_digits(is_dec, "a digit (0-9)");
        }
    }

    return { Token::Type::Numeric, { _source, start_location, _current_location() } };
}

Token Scanner::_lex_char() {
    const auto start_location = _current_location();

    _consume('\'');

    // The closing quote is searched first, so a malformed literal can be reported as a whole
    const auto content_start = _column;
    while (!_is_eol() && _current_char() != '\'') {
        const auto escaped = is_escape_marker(_current_char());
        _next(1);

        // An escaped quote doesn't close the literal (e.g. '\'')
        if (escaped && !_is_eol()) {
            _next(1);
        }
    }

    if (_is_eol()) {
        const auto span = Span(_source, start_location, _current_location());
        _diagnostics.report(reports::InvalidCharLiteral{
            .reason = {
                .value = "The closing quote is missing",
                .span = span,
            },
        });
        return { Token::Type::Numeric, span };
    }

    const auto content = std::string_view(_current_line).substr(content_start, _column - content_start);
    _consume('\'');

    // An unescaped quote (''') would otherwise be an empty literal followed by an unterminated one
    std::optional<std::string> reason;
    if (content.empty() && _try_consume('\'')) {
        reason = "The quote must be escaped as '\\''";
    } else {
        reason = char_literal_error(content);
    }

    const auto span = Span(_source, start_location, _current_location());
    if (reason.has_value()) {
        _diagnostics.report(reports::InvalidCharLiteral{
            .reason = {
                .value = reason.value(),
                .span = span,
            },
        });
    }

    return { Token::Type::Numeric, span };
}

Token Scanner::_lex_text() {
    const auto start_location = _current_location();

    _consume('"');

    while (!_is_eol() && _current_char() != '"') {
        const auto start = _current_location();
        const auto character = _current_char();
        _next(1);

        // A backslash at the end of the line leaves the literal open, which is reported below
        std::optional<std::string> reason;
        if (character == '\0') {
            reason = "A text can't contain a zero byte, as C would end the text there";
        } else if (is_escape_marker(character) && !_is_eol()) {
            reason = text_escape_error(_current_char());
            _next(1);
        }

        if (reason.has_value()) {
            _diagnostics.report(reports::InvalidTextLiteral{
                .reason = {
                    .value = reason.value(),
                    .span = Span(_source, start, _current_location()),
                },
            });
        }
    }

    if (_is_eol()) {
        const auto span = Span(_source, start_location, _current_location());
        _diagnostics.report(reports::InvalidTextLiteral{
            .reason = {
                .value = "The closing quote is missing",
                .span = span,
            },
        });
        return { Token::Type::Text, span };
    }

    _consume('"');

    return { Token::Type::Text, Span(_source, start_location, _current_location()) };
}

Token Scanner::_lex_special() {
    const auto start_location = _current_location();

    for (size_t length = 2; length > 0; length--) {
        const auto view = _peek(length);
        if (!view.has_value()) {
            continue;
        }

        auto matched = Token::lookup_special(*view);
        if (!matched.has_value()) {
            continue;
        }

        _next(length);

        return { *matched, { _source, start_location, _current_location() } };
    }

    throw utils::Error(reports::UnknownChar{
        .got = {
            .value = describe_char(_current_char()),
            .span = _current_span(),
        },
    });
}

char Scanner::_current_char() const {
    if (_is_eol()) {
        throw utils::InternalError("The scanner read past the end of a line");
    }

    return _current_line[_column];
}

bool Scanner::_is_eol() const {
    return _column >= _current_line.size();
}

Location Scanner::_current_location() const {
    // The column counts bytes, while the source counts characters as they are shown (e.g. `ü` is two bytes)
    return _source->from_index(_line_start + _column);
}

Span Scanner::_current_span() const {
    const auto location = _current_location();
    return { _source, location, _source->from_coords(_row, location.column() + 1) };
}

std::optional<std::string_view> Scanner::_peek(const size_t count) const {
    if (_column + count > _current_line.size()) {
        return std::nullopt;
    }

    return std::string_view{ _current_line.data() + _column, count };
}

void Scanner::_next(const size_t count) {
    _column += count;
}

void Scanner::_consume(const char expected) {
    if (!_try_consume(expected)) {
        _throw_unexpected(std::format("'{}'", expected));
    }
}

char Scanner::_consume(const std::function<bool(char)>& predicate, const std::string_view expected) {
    const auto consumed = _try_consume(predicate);
    if (!consumed) {
        _throw_unexpected(std::string(expected));
    }

    return *consumed;
}

void Scanner::_throw_unexpected(const std::string& expected) const {
    if (_is_eol()) {
        throw utils::Error(reports::UnexpectedEndOfLine{
            .expected = {
                .value = expected,
                .span = _current_span(),
            },
        });
    }

    throw utils::Error(reports::UnexpectedChar{
        .got = describe_char(_current_char()),
        .expected = {
            .value = expected,
            .span = _current_span(),
        },
    });
}

bool Scanner::_try_consume(const char expected) {
    return _try_consume([&](const char input) { return input == expected; }).has_value();
}

std::optional<char> Scanner::_try_consume(const std::function<bool(char)>& predicate) {
    if (_is_eol() || !predicate(_current_char())) {
        return std::nullopt;
    }

    const auto consumed = _current_char();
    _next(1);

    return consumed;
}

size_t Scanner::_leading_spaces(const std::string& line) {
    size_t count = 0;

    for (const auto& current : line) {
        if (current != ' ') {
            break;
        }
        count++;
    }

    return count;
}

bool Scanner::_ends_operand(const std::optional<Token::Type>& type) {
    if (!type.has_value()) {
        return false;
    }

    switch (type.value()) {
        case Token::Type::Identifier:
        case Token::Type::Numeric:
        case Token::Type::Text:
        case Token::Type::True:
        case Token::Type::False:
        case Token::Type::RParent:
        // Typed numeric literals end with their type (e.g. `5@u8 - 1`)
        case Token::Type::U8:
        case Token::Type::S8:
        case Token::Type::U16:
        case Token::Type::S16:
        case Token::Type::U32:
        case Token::Type::S32:
        case Token::Type::U64:
        case Token::Type::S64:
        case Token::Type::USize:
        case Token::Type::SSize:
        case Token::Type::F32:
        case Token::Type::F64:
        case Token::Type::Bool: return true;
        default: return false;
    }
}

bool Scanner::is_dec(const char input) {
    return std::isdigit(static_cast<unsigned char>(input));
}

bool Scanner::is_ident_start(const char input) {
    return std::isalpha(static_cast<unsigned char>(input)) || input == '_';
}

bool Scanner::is_ident_inner(const char input) {
    return std::isalnum(static_cast<unsigned char>(input)) || input == '_';
}

bool Scanner::is_ascii(const char input) {
    return static_cast<unsigned char>(input) <= LAST_ASCII_CHARACTER;
}

bool Scanner::is_space(const char input) {
    return std::isspace(static_cast<unsigned char>(input));
}

bool Scanner::is_hex(const char input) {
    return (input >= '0' && input <= '9') || (input >= 'a' && input <= 'f') || (input >= 'A' && input <= 'F');
}

bool Scanner::is_hex_marker(const char input) {
    return input == 'x' || input == 'X';
}

bool Scanner::is_hex_expo_marker(const char input) {
    return input == 'p' || input == 'P';
}

bool Scanner::is_bin(const char input) {
    return input == '0' || input == '1';
}

bool Scanner::is_bin_marker(const char input) {
    return input == 'b' || input == 'B';
}

bool Scanner::is_oct(const char input) {
    return (input >= '0' && input <= '7');
}

bool Scanner::is_oct_marker(const char input) {
    return input == 'o' || input == 'O';
}

bool Scanner::is_expo_marker(const char input) {
    return input == 'e' || input == 'E';
}

bool Scanner::is_sign(const char input) {
    return input == '+' || input == '-';
}

bool Scanner::is_escape_marker(const char input) {
    return input == '\\';
}

bool Scanner::is_escape(const char input) {
    return unescape(input).has_value();
}

bool Scanner::is_char_content(const char input) {
    return is_ascii(input) && input != '\'' && !is_escape_marker(input);
}

std::optional<char> Scanner::unescape(const char input) {
    switch (input) {
        case 'n': return '\n';
        case 't': return '\t';
        case 'r': return '\r';
        case '0': return '\0';
        case '\\': return '\\';
        case '\'': return '\'';
        case '"': return '"';
        default: return std::nullopt;
    }
}

std::string Scanner::unescape_text(std::string_view literal) {
    // The scanner already validated the literal, thus only the quotes need to be removed
    literal.remove_prefix(1);
    literal.remove_suffix(1);

    std::string text;
    text.reserve(literal.size());
    for (size_t index = 0; index < literal.size(); index++) {
        if (!is_escape_marker(literal[index])) {
            text += literal[index];
            continue;
        }

        index++;
        const auto escaped = unescape(literal[index]);
        if (!escaped) {
            throw utils::InternalError("The scanner accepted an invalid escape sequence");
        }

        text += *escaped;
    }

    return text;
}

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
