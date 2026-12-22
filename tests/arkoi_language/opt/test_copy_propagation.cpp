#include <optional>
#include <utility>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/opt/copy_propagation.hpp"

#include "support/il_builder.hpp"
#include "support/passes.hpp"

using testing::ElementsAre;
using namespace arkoi;

static const il::Variable PARAMETER("parameter", sem::S32_TYPE, 0);
static const il::Variable VALUE("value", sem::S32_TYPE, 0);
static const il::Variable COPY("copy", sem::S32_TYPE, 0);

/*
 * The entry only jumps to the exit, which computes a value from the parameter, so the value isn't a parameter itself:
 *
 *     $value.0 @s32 = add @s32 $parameter.0, 1
 */
static il::Function create_function() {
    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());

    function.exit()->emplace_back<il::Binary>(VALUE,
                                              PARAMETER,
                                              il::Binary::Operator::Add,
                                              il::Immediate(1),
                                              sem::S32_TYPE,
                                              std::nullopt);
    return function;
}

TEST(CopyPropagation, ReplacesACopyWithItsSource) {
    const il::Variable sum("sum", sem::S32_TYPE, 0);

    auto function = create_function();
    auto* exit = function.exit();
    exit->emplace_back<il::Assign>(COPY, VALUE, std::nullopt);
    exit->emplace_back<il::Binary>(sum, COPY, il::Binary::Operator::Add, COPY, sem::S32_TYPE, std::nullopt);
    exit->emplace_back<il::Return>(sum, std::nullopt);

    const auto optimized = test::run_passes<opt::CopyPropagation>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()),
                ElementsAre("$value.0 @s32 = add @s32 $parameter.0, 1",
                            "$copy.0 @s32 = $value.0",
                            "$sum.0 @s32 = add @s32 $value.0, $value.0",
                            "ret $sum.0"));
}

TEST(CopyPropagation, FollowsAChainOfCopies) {
    const il::Variable second_copy("second_copy", sem::S32_TYPE, 0);

    auto function = create_function();
    auto* exit = function.exit();
    exit->emplace_back<il::Assign>(COPY, VALUE, std::nullopt);
    exit->emplace_back<il::Assign>(second_copy, COPY, std::nullopt);
    exit->emplace_back<il::Return>(second_copy, std::nullopt);

    const auto optimized = test::run_passes<opt::CopyPropagation>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()),
                ElementsAre("$value.0 @s32 = add @s32 $parameter.0, 1",
                            "$copy.0 @s32 = $value.0",
                            "$second_copy.0 @s32 = $value.0",
                            "ret $value.0"));
}

TEST(CopyPropagation, ReplacesTheSourceOfAnArgument) {
    const il::Variable argument("argument", sem::S32_TYPE, 0);
    const il::Variable result("result", sem::S32_TYPE, 0);

    auto function = create_function();
    auto* exit = function.exit();
    exit->emplace_back<il::Assign>(COPY, VALUE, std::nullopt);
    exit->emplace_back<il::Argument>(argument, COPY, std::nullopt);
    exit->emplace_back<il::Call>(result,
                                 "other",
                                 std::vector<il::Operand>{ argument },
                                 sem::CallingConvention::C,
                                 std::nullopt);
    exit->emplace_back<il::Return>(result, std::nullopt);

    const auto optimized = test::run_passes<opt::CopyPropagation>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()),
                ElementsAre("$value.0 @s32 = add @s32 $parameter.0, 1",
                            "$copy.0 @s32 = $value.0",
                            "arg @s32 $value.0",
                            "$result.0 @s32 = call[c] other, 1",
                            "ret $result.0"));
}

// A parameter is bound to the register of its argument, while the register allocator can place its copy freely.
TEST(CopyPropagation, KeepsCopiesOfParameters) {
    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());

    auto* exit = function.exit();
    exit->emplace_back<il::Assign>(COPY, PARAMETER, std::nullopt);
    exit->emplace_back<il::Return>(COPY, std::nullopt);

    const auto optimized = test::run_passes<opt::CopyPropagation>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()), ElementsAre("$copy.0 @s32 = $parameter.0", "ret $copy.0"));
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
