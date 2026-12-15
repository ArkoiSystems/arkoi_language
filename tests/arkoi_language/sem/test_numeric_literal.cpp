#include <limits>
#include <memory>
#include <string>
#include <vector>

#include "gtest/gtest.h"

#include "arkoi_language/front/parser.hpp"
#include "arkoi_language/front/scanner.hpp"
#include "arkoi_language/sem/name_resolver.hpp"
#include "arkoi_language/sem/numeric_literal.hpp"
#include "arkoi_language/sem/type_resolver.hpp"

using namespace arkoi;

static sem::ResolvedNumeric parse(const std::string& literal) {
    const auto source = std::make_shared<pretty_diagnostics::StringSource>(literal);
    const auto span = pretty_diagnostics::Span(source, 0, literal.size());
    const auto token = front::Token(front::Token::Type::Numeric, span);
    const auto node = ast::Immediate(token, ast::Immediate::Kind::Numeric, span);
    return sem::parse_numeric(node);
}

static sem::ResolvedInteger parse_integer(const std::string& literal) {
    return std::get<sem::ResolvedInteger>(parse(literal));
}

static std::vector<std::string> resolve_errors(const std::string& code) {
    const auto source = std::make_shared<pretty_diagnostics::StringSource>(code);

    auto diagnostics = utils::Diagnostics();
    auto scanner = front::Scanner(source, diagnostics);
    auto parser = front::Parser(source, scanner.tokenize(), diagnostics);
    auto program = parser.parse_program();
    EXPECT_FALSE(diagnostics.has_errors()) << "The test program must be syntactically valid";

    sem::NameResolver(diagnostics).visit(program);
    sem::TypeResolver(diagnostics).visit(program);

    std::vector<std::string> codes;
    for (const auto& report : diagnostics.reports()) {
        codes.push_back(report.code().value_or("<none>"));
    }

    return codes;
}

TEST(NumericLiteral, ParsesAllBases) {
    EXPECT_EQ(parse_integer("0xFF").magnitude, 255U);
    EXPECT_EQ(parse_integer("0xFF").base, sem::NumericBase::Hex);
    EXPECT_EQ(parse_integer("0b1010").magnitude, 10U);
    EXPECT_EQ(parse_integer("0o17").magnitude, 15U);
    EXPECT_EQ(parse_integer("1_000").magnitude, 1000U);
    EXPECT_EQ(parse_integer("18446744073709551615").magnitude, std::numeric_limits<uint64_t>::max());
}

TEST(NumericLiteral, ParsesSigns) {
    EXPECT_TRUE(parse_integer("-42").negative);
    EXPECT_FALSE(parse_integer("+42").negative);
    EXPECT_EQ(parse_integer("+42").magnitude, 42U);
}

TEST(NumericLiteral, NormalizesNegativeZero) {
    const auto zero = parse_integer("-0");
    EXPECT_FALSE(zero.negative);
    EXPECT_TRUE(sem::fits_numeric_type(zero, sem::U32_TYPE));
}

TEST(NumericLiteral, ParsesCharactersThatLookFloating) {
    EXPECT_EQ(parse_integer("'e'").magnitude, uint64_t{ 'e' });
    EXPECT_EQ(parse_integer("'E'").magnitude, uint64_t{ 'E' });
    EXPECT_EQ(parse_integer("'.'").magnitude, uint64_t{ '.' });
    EXPECT_EQ(parse_integer("'p'").magnitude, uint64_t{ 'p' });
}

TEST(NumericLiteral, ParsesEscapedCharacters) {
    EXPECT_EQ(parse_integer("'\\n'").magnitude, uint64_t{ '\n' });
    EXPECT_EQ(parse_integer("'\\t'").magnitude, uint64_t{ '\t' });
    EXPECT_EQ(parse_integer("'\\r'").magnitude, uint64_t{ '\r' });
    EXPECT_EQ(parse_integer("'\\0'").magnitude, uint64_t{ '\0' });
    EXPECT_EQ(parse_integer("'\\\\'").magnitude, uint64_t{ '\\' });
    EXPECT_EQ(parse_integer("'\\''").magnitude, uint64_t{ '\'' });
}

TEST(NumericLiteral, ParsesFloating) {
    EXPECT_EQ(std::get<sem::ResolvedFloating>(parse("2.5")).value, 2.5L);
    EXPECT_EQ(std::get<sem::ResolvedFloating>(parse("-1e3")).value, -1000.0L);
    EXPECT_EQ(std::get<sem::ResolvedFloating>(parse("0x1.8p1")).value, 3.0L);
}

TEST(NumericLiteral, RejectsLiteralsBeyondSupportedRange) {
    EXPECT_THROW(parse("18446744073709551616"), sem::NumericLiteralOutOfRange);
    EXPECT_THROW(parse("1e99999"), sem::NumericLiteralOutOfRange);
}

TEST(NumericLiteral, InfersDefaultTypes) {
    EXPECT_EQ(sem::infer_default_numeric_type(parse("127")), sem::Type(sem::S8_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("-128")), sem::Type(sem::S8_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("128")), sem::Type(sem::S16_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("9223372036854775808")), sem::Type(sem::U64_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("-9223372036854775808")), sem::Type(sem::S64_TYPE));

    // Character literals default to u8, even though s8 could represent every ASCII character
    EXPECT_EQ(sem::infer_default_numeric_type(parse("'a'")), sem::Type(sem::U8_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("'\\0'")), sem::Type(sem::U8_TYPE));

    // Floating-point literals default to f64, regardless of whether f32 could represent them
    EXPECT_EQ(sem::infer_default_numeric_type(parse("0.5")), sem::Type(sem::F64_TYPE));
}

TEST(NumericLiteral, ChecksRepresentability) {
    EXPECT_TRUE(sem::fits_numeric_type(parse("255"), sem::U8_TYPE));
    EXPECT_FALSE(sem::fits_numeric_type(parse("256"), sem::U8_TYPE));
    EXPECT_TRUE(sem::fits_numeric_type(parse("-128"), sem::S8_TYPE));
    EXPECT_FALSE(sem::fits_numeric_type(parse("-129"), sem::S8_TYPE));
    EXPECT_FALSE(sem::fits_numeric_type(parse("-1"), sem::U64_TYPE));
    EXPECT_FALSE(sem::fits_numeric_type(parse("-9223372036854775809"), sem::S64_TYPE));

    EXPECT_FALSE(sem::fits_numeric_type(parse("1.5"), sem::S64_TYPE));
    EXPECT_TRUE(sem::fits_numeric_type(parse("1"), sem::F32_TYPE));
    EXPECT_FALSE(sem::fits_numeric_type(parse("1e300"), sem::F32_TYPE));
    EXPECT_TRUE(sem::fits_numeric_type(parse("1e300"), sem::F64_TYPE));
}

TEST(NumericLiteralDiagnostics, AcceptsValidLiterals) {
    const auto errors = resolve_errors(
        "fun main() @s32:\n"
        "    a @u8 = 255\n"
        "    b @s8 = -128\n"
        "    c @u32 = -0\n"
        "    d @u64 = 18446744073709551615\n"
        "    e @f32 = 1.5\n"
        "    return 'e'\n"
    );
    EXPECT_TRUE(errors.empty());
}

TEST(NumericLiteralDiagnostics, ReportsNotRepresentable) {
    EXPECT_EQ(resolve_errors("fun main() @s32:\n    x @u8 = 256\n    return 0\n"), std::vector<std::string>{ "E3004" });
    EXPECT_EQ(resolve_errors("fun main() @s32:\n    x @s32 = 1.5\n    return 0\n"), std::vector<std::string>{ "E3004" });
    EXPECT_EQ(resolve_errors("fun main() @s32:\n    return 300@u8\n"), std::vector<std::string>{ "E3004" });
}

TEST(NumericLiteralDiagnostics, ReportsOutOfRange) {
    const auto errors = resolve_errors("fun main() @s32:\n    x @u64 = 99999999999999999999\n    return 0\n");
    EXPECT_EQ(errors, std::vector<std::string>{ "E3003" });
}

TEST(NumericLiteralDiagnostics, ContinuesAfterAnError) {
    const auto errors = resolve_errors(
        "fun main() @s32:\n"
        "    x @u8 = 256\n"
        "    y @u64 = 99999999999999999999\n"
        "    return 2.5@s32\n"
    );
    EXPECT_EQ(errors, (std::vector<std::string>{ "E3004", "E3003", "E3004" }));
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
