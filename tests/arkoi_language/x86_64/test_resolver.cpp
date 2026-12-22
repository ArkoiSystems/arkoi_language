#include <cstdint>
#include <format>
#include <optional>
#include <utility>
#include <variant>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/utils/size.hpp"
#include "arkoi_language/x86_64/calling_convention.hpp"
#include "arkoi_language/x86_64/operand.hpp"
#include "arkoi_language/x86_64/resolver.hpp"

#include "support/il_builder.hpp"
#include "support/print.hpp"

using testing::ElementsAre;
using namespace arkoi::x86_64;
using namespace arkoi;

static const il::Variable VALUE("value", sem::S32_TYPE, 0);
static const il::Variable RESULT("result", sem::S32_TYPE, 0);

// One value more than the convention passes in registers, so the last one has to go on the stack.
static const size_t ON_THE_STACK = CallingConvention::of(sem::CallingConvention::C).integer_arguments.size() + 1;

// Calls `other` with one argument of the type `@s64` for each source.
static void call_other(il::BasicBlock* block, const std::vector<il::Operand>& sources) {
    std::vector<il::Operand> arguments;
    for (size_t index = 0; index < sources.size(); index++) {
        const il::Variable argument(std::format("argument{}", index), sem::S64_TYPE, 0);
        block->emplace_back<il::Argument>(argument, sources[index], std::nullopt);
        arguments.emplace_back(argument);
    }

    block->emplace_back<il::Call>(RESULT, "other", std::move(arguments), sem::CallingConvention::C, std::nullopt);
}

TEST(Resolver, PlacesVariablesInTheirRegisters) {
    auto function = test::create_main(sem::S32_TYPE);
    test::connect(function.entry(), function.exit());
    function.exit()->emplace_back<il::Assign>(VALUE, il::Immediate(1), std::nullopt);
    function.exit()->emplace_back<il::Return>(VALUE, std::nullopt);

    Resolver resolver(function, { { VALUE, Register::Base::A } });
    resolver.resolve();

    EXPECT_EQ(resolver[VALUE], Operand(Register(Register::Base::A, Size::DWORD)));
    EXPECT_EQ(resolver.stack_size(), 0);
}

// A function that calls nothing can use the bytes below the stack pointer without reserving them.
TEST(Resolver, PlacesTheLocalsOfALeafBelowTheStackPointer) {
    const il::Variable other("other", sem::S64_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE);
    test::connect(function.entry(), function.exit());
    function.exit()->emplace_back<il::Assign>(VALUE, il::Immediate(1), std::nullopt);
    function.exit()->emplace_back<il::Assign>(other, il::Immediate(int64_t{ 2 }), std::nullopt);
    function.exit()->emplace_back<il::Return>(VALUE, std::nullopt);

    Resolver resolver(function, { });
    resolver.resolve();

    EXPECT_FALSE(resolver.needs_frame());
    EXPECT_EQ(resolver[VALUE], Operand(Memory(Size::DWORD, RSP, -4)));
    EXPECT_EQ(resolver[other], Operand(Memory(Size::QWORD, RSP, -12)));
    EXPECT_EQ(resolver.stack_size(), 16);
}

TEST(Resolver, PlacesTheLocalsOfAFunctionThatCallsInItsFrame) {
    auto function = test::create_main(sem::S32_TYPE);
    test::connect(function.entry(), function.exit());
    function.exit()->emplace_back<il::Assign>(VALUE, il::Immediate(1), std::nullopt);
    call_other(function.exit(), { VALUE });
    function.exit()->emplace_back<il::Return>(RESULT, std::nullopt);

    Resolver resolver(function, { { il::Variable("argument0", sem::S64_TYPE, 0), Register::Base::DI } });
    resolver.resolve();

    EXPECT_TRUE(resolver.needs_frame());
    EXPECT_EQ(resolver[VALUE], Operand(Memory(Size::DWORD, RBP, -4)));
    EXPECT_EQ(resolver[RESULT], Operand(Memory(Size::DWORD, RBP, -8)));
}

// The return address and the saved frame pointer lie between the frame and the parameters on the stack.
TEST(Resolver, ReadsTheSeventhParameterFromAboveTheFrame) {
    std::vector<il::Variable> parameters;
    parameters.reserve(ON_THE_STACK);
    for (size_t index = 0; index < ON_THE_STACK; index++) {
        parameters.emplace_back(std::format("parameter{}", index), sem::S64_TYPE, 0);
    }

    auto function = test::create_main(sem::S32_TYPE, parameters);
    test::connect(function.entry(), function.exit());
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    Resolver resolver(function, { });
    resolver.resolve();

    EXPECT_TRUE(resolver.needs_frame());
    EXPECT_EQ(resolver[parameters.back()], Operand(Memory(Size::QWORD, RBP, 16)));
}

TEST(Resolver, PassesTheSeventhArgumentOnTheStack) {
    auto function = test::create_main(sem::S32_TYPE);
    test::connect(function.entry(), function.exit());

    std::vector<il::Operand> sources;
    sources.reserve(ON_THE_STACK);
    for (size_t index = 0; index < ON_THE_STACK; index++) {
        sources.emplace_back(il::Immediate(static_cast<int64_t>(index)));
    }
    call_other(function.exit(), sources);
    function.exit()->emplace_back<il::Return>(RESULT, std::nullopt);

    // The call comes right after its arguments.
    auto& call = std::get<il::Call>(function.exit()->instructions().at(sources.size()));

    Resolver resolver(function, { });
    resolver.resolve();

    EXPECT_EQ(resolver[call.arguments().back()], Operand(Memory(Size::QWORD, RSP, 0)));

    // The 8 bytes of the argument are reserved as 16, so the stack stays aligned at the call.
    const auto& frame = resolver.call_frames().at(&call);
    EXPECT_EQ(frame.arguments.size(), ON_THE_STACK);
    EXPECT_EQ(frame.stack_size, 16);
}

// The saved register and the locals together keep the stack aligned to 16 bytes.
TEST(Resolver, AlignsTheLocalsTogetherWithTheSavedRegisters) {
    const il::Variable saved("saved", sem::S32_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE);
    test::connect(function.entry(), function.exit());
    function.exit()->emplace_back<il::Assign>(VALUE, il::Immediate(1), std::nullopt);
    function.exit()->emplace_back<il::Assign>(saved, VALUE, std::nullopt);
    function.exit()->emplace_back<il::Return>(saved, std::nullopt);

    Resolver resolver(function, { { saved, Register::Base::B } });
    resolver.resolve();

    EXPECT_THAT(resolver.saved_registers(), ElementsAre(Register::Base::B));
    EXPECT_EQ(resolver.stack_size(), 8);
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
