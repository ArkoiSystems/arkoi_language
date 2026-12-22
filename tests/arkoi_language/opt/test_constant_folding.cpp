#include <cstdint>
#include <optional>
#include <variant>

#include "gtest/gtest.h"

#include "../../support/print.hpp"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/opt/constant_folding.hpp"

using namespace arkoi;

static il::Operand fold_cast(const il::Immediate& source, const sem::Type& to) {
    const il::Variable result("result", to);

    il::BasicBlock block("block");
    block.emplace_back<il::Cast>(result, source, source.type(), std::nullopt);

    opt::ConstantFolding pass;
    EXPECT_TRUE(pass.on_block(block));

    return std::get<il::Assign>(block.instructions().front()).value();
}

TEST(ConstantFolding, KeepsTheSignOfSignedTypes) {
    const il::Immediate source(int32_t{ -1 });

    EXPECT_EQ(fold_cast(source, sem::S8_TYPE), il::Operand(il::Immediate(int32_t{ -1 })));
    EXPECT_EQ(fold_cast(source, sem::S16_TYPE), il::Operand(il::Immediate(int32_t{ -1 })));
    EXPECT_EQ(fold_cast(source, sem::S32_TYPE), il::Operand(il::Immediate(int32_t{ -1 })));
    EXPECT_EQ(fold_cast(source, sem::S64_TYPE), il::Operand(il::Immediate(int64_t{ -1 })));
}

TEST(ConstantFolding, WrapsNegativeValuesOfUnsignedTypes) {
    const il::Immediate source(int32_t{ -1 });

    EXPECT_EQ(fold_cast(source, sem::U8_TYPE), il::Operand(il::Immediate(uint32_t{ UINT8_MAX })));
    EXPECT_EQ(fold_cast(source, sem::U16_TYPE), il::Operand(il::Immediate(uint32_t{ UINT16_MAX })));
    EXPECT_EQ(fold_cast(source, sem::U32_TYPE), il::Operand(il::Immediate(uint32_t{ UINT32_MAX })));
    EXPECT_EQ(fold_cast(source, sem::U64_TYPE), il::Operand(il::Immediate(uint64_t{ UINT64_MAX })));
}

TEST(ConstantFolding, TruncatesToTheTargetType) {
    const il::Immediate source(int32_t{ 456 });

    EXPECT_EQ(fold_cast(source, sem::U8_TYPE), il::Operand(il::Immediate(uint32_t{ 200 })));
    EXPECT_EQ(fold_cast(source, sem::S8_TYPE), il::Operand(il::Immediate(int32_t{ -56 })));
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
