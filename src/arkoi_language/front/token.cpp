#include "arkoi_language/front/token.hpp"

#include <format>
#include <sstream>
#include <unordered_map>

#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::front;
using namespace arkoi;

static std::string span_text(const pretty_diagnostics::Span& span) {
    std::ostringstream text;
    text << span;
    return text.str();
}

std::string Token::describe() const {
    switch (_type) {
        case Type::Indentation: return "indentation";
        case Type::Dedentation: return "end of the block";
        case Type::Newline: return "end of the line";
        case Type::EndOfFile: return "end of the file";
        default: break;
    }

    const auto text = _span.substr();
    if (_type == Type::Identifier) {
        return std::format("identifier '{}'", text);
    }

    if (_type == Type::Text) {
        return std::format("text literal {}", text);
    }

    if (_type == Type::Character) {
        return std::format("character literal {}", text);
    }

    if (_type == Type::Integer || _type == Type::Floating) {
        return std::format("number '{}'", text);
    }

    return std::format("'{}'", text);
}

std::string Token::describe_expected(const Type type) {
    switch (type) {
        case Type::Indentation: return "an indented block";
        case Type::Dedentation: return "the end of the block";
        case Type::Newline: return "the end of the line";

        case Type::Integer: return "an integer";
        case Type::Floating: return "a floating-point number";
        case Type::Character: return "a character";
        case Type::Text: return "a text";
        case Type::Identifier: return "an identifier";
        case Type::Comment: return "a comment";

        case Type::If:
        case Type::Else:
        case Type::Fun:
        case Type::Extern:
        case Type::Return:
        case Type::U8:
        case Type::S8:
        case Type::U16:
        case Type::S16:
        case Type::U32:
        case Type::S32:
        case Type::U64:
        case Type::S64:
        case Type::USize:
        case Type::SSize:
        case Type::F32:
        case Type::F64:
        case Type::Bool:
        case Type::True:
        case Type::False:
        case Type::While:
        case Type::And:
        case Type::Or:
        case Type::Not:
        case Type::Mut:
        case Type::Auto: return std::format("'{}'", type);

        case Type::LParent: return "'('";
        case Type::RParent: return "')'";
        case Type::LBracket: return "'['";
        case Type::RBracket: return "']'";
        case Type::At: return "'@'";
        case Type::Comma: return "','";
        case Type::Plus: return "'+'";
        case Type::Minus: return "'-'";
        case Type::Slash: return "'/'";
        case Type::Asterisk: return "'*'";
        case Type::PlusPercent: return "'+%'";
        case Type::MinusPercent: return "'-%'";
        case Type::AsteriskPercent: return "'*%'";
        case Type::GreaterThan: return "'>'";
        case Type::LessThan: return "'<'";
        case Type::EqualSign: return "'='";
        case Type::GreaterEqual: return "'>='";
        case Type::LessEqual: return "'<='";
        case Type::Equal: return "'=='";
        case Type::NotEqual: return "'!='";
        case Type::Colon: return "':'";

        case Type::EndOfFile: return "the end of the file";
        case Type::Unknown: return "an unknown token";
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

std::optional<Token::Type> Token::lookup_keyword(const std::string_view& value) {
    static const std::unordered_map<std::string_view, Type> KEYWORDS = {
        { "if", Type::If },         { "else", Type::Else },   { "fun", Type::Fun },     { "return", Type::Return },
        { "extern", Type::Extern }, { "u8", Type::U8 },       { "s8", Type::S8 },       { "u16", Type::U16 },
        { "s16", Type::S16 },       { "u32", Type::U32 },     { "s32", Type::S32 },     { "u64", Type::U64 },
        { "s64", Type::S64 },       { "usize", Type::USize }, { "ssize", Type::SSize }, { "f64", Type::F64 },
        { "f32", Type::F32 },       { "bool", Type::Bool },   { "true", Type::True },   { "false", Type::False },
        { "while", Type::While },   { "and", Type::And },     { "or", Type::Or },       { "not", Type::Not },
        { "mut", Type::Mut },       { "auto", Type::Auto },
    };

    const auto keyword = KEYWORDS.find(value);
    if (keyword != KEYWORDS.end()) {
        return { keyword->second };
    }

    return std::nullopt;
}

std::optional<Token::Type> Token::lookup_special(const std::string_view& value) {
    static const std::unordered_map<std::string_view, Type> SPECIAL = {
        { "!=", Type::NotEqual },    { "==", Type::Equal },        { ">=", Type::GreaterEqual },
        { "<=", Type::LessEqual },   { "(", Type::LParent },       { ")", Type::RParent },
        { "[", Type::LBracket },     { "]", Type::RBracket },      { "@", Type::At },
        { ",", Type::Comma },        { "+", Type::Plus },          { "-", Type::Minus },
        { "/", Type::Slash },        { "*", Type::Asterisk },      { ">", Type::GreaterThan },
        { "<", Type::LessThan },     { "=", Type::EqualSign },     { ":", Type::Colon },
        { "+%", Type::PlusPercent }, { "-%", Type::MinusPercent }, { "*%", Type::AsteriskPercent },
    };

    const auto special = SPECIAL.find(value);
    if (special != SPECIAL.end()) {
        return { special->second };
    }

    return std::nullopt;
}

std::string_view front::to_string(Token::Type type) {
    switch (type) {
        case Token::Type::Indentation: return "Indentation";
        case Token::Type::Dedentation: return "Dedentation";
        case Token::Type::Newline: return "Newline";

        case Token::Type::Integer: return "Integer";
        case Token::Type::Floating: return "Floating";
        case Token::Type::Character: return "Character";
        case Token::Type::Text: return "Text";
        case Token::Type::Identifier: return "Identifier";
        case Token::Type::Comment: return "Comment";

        case Token::Type::If: return "if";
        case Token::Type::Else: return "else";
        case Token::Type::Fun: return "fun";
        case Token::Type::Extern: return "extern";
        case Token::Type::Return: return "return";
        case Token::Type::U8: return "u8";
        case Token::Type::S8: return "s8";
        case Token::Type::U16: return "u16";
        case Token::Type::S16: return "s16";
        case Token::Type::U32: return "u32";
        case Token::Type::S32: return "s32";
        case Token::Type::U64: return "u64";
        case Token::Type::S64: return "s64";
        case Token::Type::USize: return "usize";
        case Token::Type::SSize: return "ssize";
        case Token::Type::F32: return "f32";
        case Token::Type::F64: return "f64";
        case Token::Type::Bool: return "bool";
        case Token::Type::True: return "true";
        case Token::Type::False: return "false";
        case Token::Type::While: return "while";
        case Token::Type::And: return "and";
        case Token::Type::Or: return "or";
        case Token::Type::Not: return "not";
        case Token::Type::Mut: return "mut";
        case Token::Type::Auto: return "auto";

        case Token::Type::LParent: return "LParent";
        case Token::Type::RParent: return "RParent";
        case Token::Type::LBracket: return "LBracket";
        case Token::Type::RBracket: return "RBracket";
        case Token::Type::At: return "At";
        case Token::Type::Comma: return "Comma";
        case Token::Type::Plus: return "Plus";
        case Token::Type::Minus: return "Minus";
        case Token::Type::Slash: return "Slash";
        case Token::Type::Asterisk: return "Asterisk";
        case Token::Type::PlusPercent: return "PlusPercent";
        case Token::Type::MinusPercent: return "MinusPercent";
        case Token::Type::AsteriskPercent: return "AsteriskPercent";
        case Token::Type::GreaterThan: return "GreaterThan";
        case Token::Type::LessThan: return "LessThan";
        case Token::Type::EqualSign: return "EqualSign";
        case Token::Type::GreaterEqual: return "GreaterEqual";
        case Token::Type::LessEqual: return "LessEqual";
        case Token::Type::Equal: return "Equal";
        case Token::Type::NotEqual: return "NotEqual";
        case Token::Type::Colon: return "Colon";

        case Token::Type::EndOfFile: return "EndOfFile";
        case Token::Type::Unknown: return "Unknown";
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

std::string front::to_string(const Token& token) {
    return std::format(R"(Token(kind="{}", span="{}"))", token.type(), span_text(token.span()));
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
