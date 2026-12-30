#include <cstdint>
#include <limits>
#include <optional>
#include <string>
#include <variant>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/front/scanner.hpp"
#include "arkoi_language/front/token.hpp"
#include "arkoi_language/sem/numeric_literal.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/reports.hpp"

#include "support/analyze.hpp"
#include "support/programs.hpp"
#include "support/report_collector.hpp"

using testing::ElementsAre;
using testing::IsEmpty;
using namespace arkoi;

static ast::Immediate::Kind kind_of(const front::Token& token) {
    switch (token.type()) {
        case front::Token::Type::Floating: return ast::Immediate::Kind::Floating;
        case front::Token::Type::Character: return ast::Immediate::Kind::Character;
        default: return ast::Immediate::Kind::Integer;
    }
}

// Scans the literal on its own, so it is the kind of number that the scanner sees in it
static sem::ResolvedNumeric parse(const std::string& literal) {
    test::ReportCollector collector;
    pretty_diagnostics::DiagnosticSink diagnostics(collector);
    const auto token = front::Scanner(pretty_diagnostics::make_source(literal), diagnostics).tokenize().front();
    const auto node = ast::Immediate(token, kind_of(token), token.span());
    return sem::parse_numeric(node);
}

static sem::ResolvedInteger parse_integer(const std::string& literal) {
    return std::get<sem::ResolvedInteger>(parse(literal));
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

TEST(NumericLiteral, RejectsLiteralsBeyondTheSupportedRange) {
    EXPECT_THROW(parse("18446744073709551616"), utils::Error<reports::NumericLiteralOutOfRange>);
    EXPECT_THROW(parse("1e99999"), utils::Error<reports::NumericLiteralOutOfRange>);
}

TEST(NumericLiteral, InfersDefaultTypes) {
    EXPECT_EQ(sem::infer_default_numeric_type(parse("0")), sem::Type(sem::S32_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("-128")), sem::Type(sem::S32_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("32768")), sem::Type(sem::S32_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("2147483647")), sem::Type(sem::S32_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("-2147483648")), sem::Type(sem::S32_TYPE));

    // A larger integer keeps the default type, and gets an error that it doesn't fit
    EXPECT_EQ(sem::infer_default_numeric_type(parse("2147483648")), sem::Type(sem::S32_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("9223372036854775808")), sem::Type(sem::S32_TYPE));

    // Character literals default to u8, even though s8 could represent every ASCII character
    EXPECT_EQ(sem::infer_default_numeric_type(parse("'a'")), sem::Type(sem::U8_TYPE));
    EXPECT_EQ(sem::infer_default_numeric_type(parse("'\\0'")), sem::Type(sem::U8_TYPE));

    // Floating-point literals default to f64, regardless of whether f32 could represent them
    EXPECT_EQ(sem::infer_default_numeric_type(parse("0.5")), sem::Type(sem::F64_TYPE));
}

TEST(NumericLiteral, ChoosesTheSmallestIntegerType) {
    EXPECT_EQ(sem::smallest_integer_type(parse("2147483647")), sem::Type(sem::S32_TYPE));
    EXPECT_EQ(sem::smallest_integer_type(parse("-2147483648")), sem::Type(sem::S32_TYPE));
    EXPECT_EQ(sem::smallest_integer_type(parse("2147483648")), sem::Type(sem::S64_TYPE));
    EXPECT_EQ(sem::smallest_integer_type(parse("-2147483649")), sem::Type(sem::S64_TYPE));
    EXPECT_EQ(sem::smallest_integer_type(parse("9223372036854775808")), sem::Type(sem::U64_TYPE));
    EXPECT_EQ(sem::smallest_integer_type(parse("18446744073709551615")), sem::Type(sem::U64_TYPE));

    // None of them holds it
    EXPECT_EQ(sem::smallest_integer_type(parse("-9223372036854775809")), std::nullopt);
    EXPECT_EQ(sem::smallest_integer_type(parse("'a'")), std::nullopt);
    EXPECT_EQ(sem::smallest_integer_type(parse("0.5")), std::nullopt);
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

TEST(NumericLiteral, AcceptsValidLiterals) {
    const auto errors = test::error_codes(test::analyze("fun main() @s32:\n"
                                                        "    a @u8 = 255\n"
                                                        "    b @s8 = -128\n"
                                                        "    c @u32 = -0\n"
                                                        "    d @u64 = 18446744073709551615\n"
                                                        "    e @f32 = 1.5\n"
                                                        "    return 'e'\n"));
    EXPECT_THAT(errors, IsEmpty());
}

TEST(NumericLiteral, ReportsLiteralsThatDontFitTheirType) {
    EXPECT_THAT(test::error_codes(test::analyze(test::in_main("x @u8 = 256"))), ElementsAre("E3004"));
    EXPECT_THAT(test::error_codes(test::analyze(test::in_main("x @s32 = 1.5"))), ElementsAre("E3004"));
    EXPECT_THAT(test::error_codes(test::analyze(test::function_returning("main", "@u8(300)"))), ElementsAre("E3004"));
}

TEST(NumericLiteral, ReportsLiteralsOutOfRange) {
    const auto errors = test::error_codes(test::analyze(test::in_main("x @u64 = 99999999999999999999")));
    EXPECT_THAT(errors, ElementsAre("E3003"));
}

TEST(NumericLiteral, ContinuesAfterAnError) {
    const auto errors = test::error_codes(test::analyze("fun main() @s32:\n"
                                                        "    x @u8 = 256\n"
                                                        "    y @u64 = 99999999999999999999\n"
                                                        "    return @s32(2.5)\n"));
    EXPECT_THAT(errors, ElementsAre("E3004", "E3003", "E3004"));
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
