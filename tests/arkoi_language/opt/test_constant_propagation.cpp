#include <cstdint>
#include <optional>
#include <utility>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/opt/constant_propagation.hpp"

#include "support/il_builder.hpp"
#include "support/passes.hpp"

using testing::ElementsAre;
using namespace arkoi;

static const il::Variable PARAMETER("parameter", sem::S32_TYPE, 0);
static const il::Variable CONSTANT("constant", sem::S32_TYPE, 0);

static constexpr int32_t PROPAGATED = 5;

TEST(ConstantPropagation, ReplacesAVariableWithItsConstant) {
    const il::Variable sum("sum", sem::S32_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());

    auto* exit = function.exit();
    exit->emplace_back<il::Assign>(CONSTANT, il::Immediate(PROPAGATED), std::nullopt);
    exit->emplace_back<il::Binary>(sum, PARAMETER, il::Binary::Operator::Add, CONSTANT, sem::S32_TYPE, std::nullopt);
    exit->emplace_back<il::Return>(sum, std::nullopt);

    const auto optimized = test::run_passes<opt::ConstantPropagation>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()),
                ElementsAre("$constant.0 @s32 = 5", "$sum.0 @s32 = add @s32 $parameter.0, 5", "ret $sum.0"));
}

TEST(ConstantPropagation, ReplacesTheConditionOfABranch) {
    const il::Variable condition("condition", sem::BOOL_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE);
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    auto* other = function.emplace_back("other");
    test::connect(other, function.exit());

    auto* entry = function.entry();
    entry->emplace_back<il::Assign>(condition, il::Immediate(true), std::nullopt);
    test::connect(entry, function.exit(), other, condition);

    const auto optimized = test::run_passes<opt::ConstantPropagation>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.entry()),
                ElementsAre("$condition.0 @bool = 1", "if 1 then other else main_exit"));
}

TEST(ConstantPropagation, ReplacesTheSourcesOfOtherInstructions) {
    const il::Variable converted("converted", sem::F64_TYPE, 0);
    const il::Variable argument("argument", sem::S32_TYPE, 0);
    const il::Variable result("result", sem::S32_TYPE, 0);
    const il::Variable copy("copy", sem::S32_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE);
    test::connect(function.entry(), function.exit());

    auto* exit = function.exit();
    exit->emplace_back<il::Assign>(CONSTANT, il::Immediate(PROPAGATED), std::nullopt);
    exit->emplace_back<il::Cast>(converted, CONSTANT, sem::S32_TYPE, std::nullopt);
    exit->emplace_back<il::Argument>(argument, CONSTANT, std::nullopt);
    exit->emplace_back<il::Call>(result,
                                 "other",
                                 std::vector<il::Operand>{ argument },
                                 sem::CallingConvention::C,
                                 std::nullopt);
    exit->emplace_back<il::Assign>(copy, CONSTANT, std::nullopt);
    exit->emplace_back<il::Return>(CONSTANT, std::nullopt);

    const auto optimized = test::run_passes<opt::ConstantPropagation>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()),
                ElementsAre("$constant.0 @s32 = 5",
                            "$converted.0 @f64 = cast @s32 5",
                            "arg @s32 5",
                            "$result.0 @s32 = call[c] other, 1",
                            "$copy.0 @s32 = 5",
                            "ret 5"));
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
