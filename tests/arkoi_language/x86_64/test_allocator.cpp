#include <algorithm>
#include <cstdint>
#include <format>
#include <optional>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/x86_64/allocator.hpp"
#include "arkoi_language/x86_64/calling_convention.hpp"

#include "support/il_builder.hpp"
#include "support/print.hpp"

using testing::Contains;
using namespace arkoi::x86_64;
using namespace arkoi;

static const auto& c_convention = CallingConvention::of(sem::CallingConvention::C);

static const il::Variable PARAMETER("parameter", sem::S32_TYPE, 0);
static const il::Variable ARGUMENT("argument", sem::S32_TYPE, 0);
static const il::Variable RESULT("result", sem::S32_TYPE, 0);

static constexpr double FLOATING = 1.5;

// Calls `other` with the parameter, where the result of the call is `RESULT`.
static void call_other(il::BasicBlock* block) {
    block->emplace_back<il::Argument>(ARGUMENT, PARAMETER, std::nullopt);
    block->emplace_back<il::Call>(RESULT,
                                  "other",
                                  std::vector<il::Operand>{ ARGUMENT },
                                  sem::CallingConvention::C,
                                  std::nullopt);
}

TEST(RegisterAllocator, PlacesParametersInTheRegistersOfTheirArguments) {
    const il::Variable second("second", sem::S32_TYPE, 0);
    const il::Variable sum("sum", sem::S32_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE, { PARAMETER, second });
    test::connect(function.entry(), function.exit());
    function.exit()
        ->emplace_back<il::Binary>(sum, PARAMETER, il::Binary::Operator::Add, second, sem::S32_TYPE, std::nullopt);
    function.exit()->emplace_back<il::Return>(sum, std::nullopt);

    const auto registers = RegisterAllocator(function).allocate();

    EXPECT_EQ(registers.at(PARAMETER), Register::Base::DI);
    EXPECT_EQ(registers.at(second), Register::Base::SI);
}

TEST(RegisterAllocator, GivesVariablesThatLiveAtTheSameTimeDifferentRegisters) {
    const il::Variable first("first", sem::S32_TYPE, 0);
    const il::Variable second("second", sem::S32_TYPE, 0);
    const il::Variable sum("sum", sem::S32_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());

    auto* exit = function.exit();
    exit->emplace_back<il::Binary>(first,
                                   PARAMETER,
                                   il::Binary::Operator::Add,
                                   il::Immediate(1),
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Binary>(second,
                                   PARAMETER,
                                   il::Binary::Operator::Add,
                                   il::Immediate(2),
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Binary>(sum, first, il::Binary::Operator::Add, second, sem::S32_TYPE, std::nullopt);
    exit->emplace_back<il::Return>(sum, std::nullopt);

    const auto registers = RegisterAllocator(function).allocate();

    ASSERT_TRUE(registers.contains(first));
    ASSERT_TRUE(registers.contains(second));
    EXPECT_NE(registers.at(first), registers.at(second));
    EXPECT_THAT(c_convention.integer_caller_saved, Contains(registers.at(first)));
    EXPECT_THAT(c_convention.integer_caller_saved, Contains(registers.at(second)));
}

// A call can change every register that the caller saves, so the value must be in one that the called function saves.
TEST(RegisterAllocator, KeepsAnIntegerInARegisterThatSurvivesACall) {
    const il::Variable value("value", sem::S32_TYPE, 0);
    const il::Variable sum("sum", sem::S32_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());

    auto* exit = function.exit();
    exit->emplace_back<il::Binary>(value,
                                   PARAMETER,
                                   il::Binary::Operator::Add,
                                   il::Immediate(1),
                                   sem::S32_TYPE,
                                   std::nullopt);
    call_other(exit);
    exit->emplace_back<il::Binary>(sum, value, il::Binary::Operator::Add, RESULT, sem::S32_TYPE, std::nullopt);
    exit->emplace_back<il::Return>(sum, std::nullopt);

    const auto registers = RegisterAllocator(function).allocate();

    ASSERT_TRUE(registers.contains(value));
    EXPECT_THAT(c_convention.integer_callee_saved, Contains(registers.at(value)));
}

// No register for floats survives a call, so the float has to wait on the stack.
TEST(RegisterAllocator, LeavesAFloatThatLivesAcrossACallOnTheStack) {
    const il::Variable value("value", sem::F64_TYPE, 0);
    const il::Variable doubled("doubled", sem::F64_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());

    auto* exit = function.exit();
    exit->emplace_back<il::Assign>(value, il::Immediate(FLOATING), std::nullopt);
    call_other(exit);
    exit->emplace_back<il::Binary>(doubled, value, il::Binary::Operator::Add, value, sem::F64_TYPE, std::nullopt);
    exit->emplace_back<il::Return>(RESULT, std::nullopt);

    const auto registers = RegisterAllocator(function).allocate();

    EXPECT_FALSE(registers.contains(value));
    EXPECT_TRUE(registers.contains(doubled));
}

// A division calculates in A and D, so neither the value that lives across it nor its divisor can be in them.
TEST(RegisterAllocator, KeepsValuesOutOfTheRegistersThatADivisionOverwrites) {
    const il::Variable value("value", sem::S32_TYPE, 0);
    const il::Variable divisor("divisor", sem::S32_TYPE, 0);
    const il::Variable quotient("quotient", sem::S32_TYPE, 0);
    const il::Variable sum("sum", sem::S32_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());

    auto* exit = function.exit();
    exit->emplace_back<il::Binary>(value,
                                   PARAMETER,
                                   il::Binary::Operator::Add,
                                   il::Immediate(1),
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Binary>(divisor,
                                   PARAMETER,
                                   il::Binary::Operator::Add,
                                   il::Immediate(2),
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Binary>(quotient,
                                   PARAMETER,
                                   il::Binary::Operator::Div,
                                   divisor,
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Binary>(sum, value, il::Binary::Operator::Add, quotient, sem::S32_TYPE, std::nullopt);
    exit->emplace_back<il::Return>(sum, std::nullopt);

    const auto registers = RegisterAllocator(function).allocate();

    for (const auto& variable : { value, divisor }) {
        ASSERT_TRUE(registers.contains(variable));
        EXPECT_NE(registers.at(variable), Register::Base::A);
        EXPECT_NE(registers.at(variable), Register::Base::D);
    }
}

// One more value is live at the same time than there are integer registers, so at least one stays on the stack.
TEST(RegisterAllocator, LeavesVariablesOnTheStackIfTheRegistersRunOut) {
    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());
    auto* exit = function.exit();

    std::vector<il::Variable> values;
    const auto register_count = c_convention.integer_caller_saved.size() + c_convention.integer_callee_saved.size();
    for (size_t index = 0; index <= register_count; index++) {
        values.emplace_back(std::format("value{}", index), sem::S32_TYPE, 0);
        exit->emplace_back<il::Binary>(values.back(),
                                       PARAMETER,
                                       il::Binary::Operator::Add,
                                       il::Immediate(static_cast<int32_t>(index)),
                                       sem::S32_TYPE,
                                       std::nullopt);
    }

    // Every value is used after all of them are computed, so they're all live at the same time.
    il::Variable sum = values.front();
    for (size_t index = 1; index < values.size(); index++) {
        const il::Variable next(std::format("sum{}", index), sem::S32_TYPE, 0);
        exit->emplace_back<il::Binary>(next,
                                       sum,
                                       il::Binary::Operator::Add,
                                       values[index],
                                       sem::S32_TYPE,
                                       std::nullopt);
        sum = next;
    }
    exit->emplace_back<il::Return>(sum, std::nullopt);

    const auto registers = RegisterAllocator(function).allocate();

    const auto in_registers =
        std::ranges::count_if(values, [&](const auto& value) { return registers.contains(value); });
    EXPECT_LT(static_cast<size_t>(in_registers), values.size());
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
