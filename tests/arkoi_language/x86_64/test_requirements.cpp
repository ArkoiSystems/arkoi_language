#include <optional>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/x86_64/requirements.hpp"

#include "support/print.hpp"

using testing::ElementsAre;
using testing::IsEmpty;
using namespace arkoi::x86_64;
using namespace arkoi;

static const il::Variable LEFT("left", sem::S32_TYPE, 0);
static const il::Variable RIGHT("right", sem::S32_TYPE, 0);
static const il::Variable RESULT("result", sem::S32_TYPE, 0);

static il::Instruction calculation(il::Binary::Operator op, const sem::Type& type) {
    return il::Binary(RESULT, LEFT, op, RIGHT, type, std::nullopt);
}

// A function of C keeps the registers that it saves for its caller, and may overwrite all others.
TEST(Requirements, OverwritesTheRegistersThatACallDoesntPreserve) {
    const il::Instruction call =
        il::Call(RESULT, "other", std::vector<il::Operand>{ }, sem::CallingConvention::C, std::nullopt);

    const auto requirements = Requirements::of(call);

    EXPECT_TRUE(requirements.overwrites(Register::Base::A));
    EXPECT_TRUE(requirements.overwrites(Register::Base::XMM0));
    EXPECT_FALSE(requirements.overwrites(Register::Base::B));
    EXPECT_THAT(requirements.read_afterwards, IsEmpty());
}

TEST(Requirements, DividesIntegersInAAndD) {
    const auto requirements = Requirements::of(calculation(il::Binary::Operator::Div, sem::S32_TYPE));

    EXPECT_THAT(requirements.overwritten, ElementsAre(Register::Base::A, Register::Base::D));
    EXPECT_THAT(requirements.read_afterwards, ElementsAre(il::Operand(RIGHT)));
}

// The quotient and the remainder of 8 bits are both in AX.
TEST(Requirements, DividesBytesOnlyInA) {
    const auto requirements = Requirements::of(calculation(il::Binary::Operator::Div, sem::U8_TYPE));

    EXPECT_THAT(requirements.overwritten, ElementsAre(Register::Base::A));
}

// A signed product has a form of IMUL with two operands, but an unsigned one only has MUL, which calculates in A and D.
TEST(Requirements, MultipliesOnlyUnsignedIntegersInAAndD) {
    EXPECT_THAT(Requirements::of(calculation(il::Binary::Operator::Mul, sem::S32_TYPE)).overwritten, IsEmpty());
    EXPECT_THAT(Requirements::of(calculation(il::Binary::Operator::Mul, sem::U32_TYPE)).overwritten,
                ElementsAre(Register::Base::A, Register::Base::D));
}

TEST(Requirements, CalculatesFloatsWithoutOverwritingRegisters) {
    const auto requirements = Requirements::of(calculation(il::Binary::Operator::Div, sem::F64_TYPE));

    EXPECT_THAT(requirements.overwritten, IsEmpty());
    EXPECT_THAT(requirements.read_afterwards, IsEmpty());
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
