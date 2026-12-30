#include <optional>
#include <string>
#include <utility>
#include <variant>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/opt/simplify_cfg.hpp"

#include "support/il_builder.hpp"
#include "support/passes.hpp"
#include "support/print.hpp"

using testing::Pair;
using testing::UnorderedElementsAre;
using namespace arkoi;

static const il::Variable FIRST_RESULT("first", sem::S32_TYPE, 0);

/*
 * The exit block selects the result of both sides, where the right side consists of two blocks. Both blocks of the
 * right side assign a value, or only the first one does, which leaves the second one with nothing but a jump:
 *
 *            [   entry   ]
 *           /             \
 *      [left]           [right]
 *          |               |
 *          |          [right_end]
 *           \             /
 *            [   exit    ]
 */
static il::Function create_function(const bool assign_in_right_end,
                                    const il::Operand& condition = test::UNKNOWN_CONDITION) {
    auto function = test::create_main(sem::S32_TYPE);

    auto* left = function.emplace_back("left");
    auto* right = function.emplace_back("right");
    auto* right_end = function.emplace_back("right_end");

    test::connect(function.entry(), right, left, condition);

    left->emplace_back<il::Assign>(test::LEFT_RESULT, il::Immediate(1), std::nullopt);
    test::connect(left, function.exit());

    if (assign_in_right_end) {
        right->emplace_back<il::Assign>(FIRST_RESULT, il::Immediate(3), std::nullopt);
        right_end->emplace_back<il::Assign>(test::RIGHT_RESULT, il::Immediate(2), std::nullopt);
    } else {
        right->emplace_back<il::Assign>(test::RIGHT_RESULT, il::Immediate(2), std::nullopt);
    }
    test::connect(right, right_end);
    test::connect(right_end, function.exit());

    const il::Phi::Incoming incoming{
        { left->label(), test::LEFT_RESULT },
        { right_end->label(), test::RIGHT_RESULT },
    };
    function.exit()->emplace_back<il::Phi>(test::RESULT, incoming, std::nullopt);
    function.exit()->emplace_back<il::Return>(test::RESULT, std::nullopt);

    return function;
}

static il::Phi::Incoming exit_incoming(const il::Function& function) {
    return std::get<il::Phi>(function.exit()->instructions().front()).incoming();
}

TEST(SimplifyCFG, UpdatesThePhiWhenMergingABlock) {
    const auto function = test::run_passes<opt::SimplifyCFG>(create_function(true));

    EXPECT_FALSE(function.block_pool().contains("right_end"));
    EXPECT_THAT(exit_incoming(function),
                UnorderedElementsAre(Pair("left", test::LEFT_RESULT), Pair("right", test::RIGHT_RESULT)));
}

TEST(SimplifyCFG, UpdatesThePhiWhenRemovingAProxyBlock) {
    const auto function = test::run_passes<opt::SimplifyCFG>(create_function(false));

    EXPECT_FALSE(function.block_pool().contains("right_end"));
    EXPECT_THAT(exit_incoming(function),
                UnorderedElementsAre(Pair("left", test::LEFT_RESULT), Pair("right", test::RIGHT_RESULT)));
}

TEST(SimplifyCFG, RemovesAProxyBlockWithSeveralPredecessors) {
    auto function = test::create_main(sem::S32_TYPE);

    auto* left = function.emplace_back("left");
    auto* right = function.emplace_back("right");
    auto* proxy = function.emplace_back("proxy");

    test::connect(function.entry(), right, left);
    left->emplace_back<il::Assign>(test::LEFT_RESULT, il::Immediate(1), std::nullopt);
    test::connect(left, proxy);
    right->emplace_back<il::Assign>(test::RIGHT_RESULT, il::Immediate(2), std::nullopt);
    test::connect(right, proxy);
    test::connect(proxy, function.exit());

    const il::Phi::Incoming incoming{ { proxy->label(), test::RESULT } };
    function.exit()->emplace_back<il::Phi>(test::RESULT, incoming, std::nullopt);
    function.exit()->emplace_back<il::Return>(test::RESULT, std::nullopt);

    function = test::run_passes<opt::SimplifyCFG>(std::move(function));

    EXPECT_FALSE(function.block_pool().contains("proxy"));
    EXPECT_THAT(exit_incoming(function), UnorderedElementsAre(Pair("left", test::RESULT), Pair("right", test::RESULT)));
}

/*
 * The if of the entry jumps to the exit block through a block with a value or through one that only jumps on:
 *
 *       [ main_entry ]
 *        /          \
 *    [first]      [proxy]
 *        \          /
 *       [ main_exit  ]
 */
static il::Function create_branch_to_proxy() {
    auto function = test::create_main(sem::S32_TYPE);

    auto* first = function.emplace_back("first");
    auto* proxy = function.emplace_back("proxy");

    test::connect(function.entry(), proxy, first);
    first->emplace_back<il::Assign>(test::LEFT_RESULT, il::Immediate(1), std::nullopt);
    test::connect(first, function.exit());
    test::connect(proxy, function.exit());

    return function;
}

TEST(SimplifyCFG, RemovesAProxyBlockBehindAnIf) {
    auto function = create_branch_to_proxy();
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    function = test::run_passes<opt::SimplifyCFG>(std::move(function));

    EXPECT_FALSE(function.block_pool().contains("proxy"));
    EXPECT_EQ(function.entry()->next(), function.exit());
    EXPECT_EQ(std::get<il::If>(function.entry()->instructions().back()).next(), function.exit()->label());
}

// An if would run the copies of the phi on both of its paths, so the block stays where they go
TEST(SimplifyCFG, KeepsAProxyBlockBehindAnIfInFrontOfAPhi) {
    auto function = create_branch_to_proxy();
    function.entry()->instructions().insert(function.entry()->instructions().begin(),
                                            il::Assign(test::RIGHT_RESULT, il::Immediate(2), std::nullopt));

    const il::Phi::Incoming incoming{
        { "first", test::LEFT_RESULT },
        { "proxy", test::RIGHT_RESULT },
    };
    function.exit()->emplace_back<il::Phi>(test::RESULT, incoming, std::nullopt);
    function.exit()->emplace_back<il::Return>(test::RESULT, std::nullopt);

    function = test::run_passes<opt::SimplifyCFG>(std::move(function));

    EXPECT_TRUE(function.block_pool().contains("proxy"));
}

TEST(SimplifyCFG, TurnsAnIfWhoseEdgesLeadToTheSameBlockIntoAGoto) {
    auto function = test::create_main(sem::S32_TYPE);
    auto* proxy = function.emplace_back("proxy");

    test::connect(function.entry(), proxy, function.exit());
    test::connect(proxy, function.exit());
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    function = test::run_passes<opt::SimplifyCFG>(std::move(function));

    // Without the if, the exit block is merged into the entry
    EXPECT_EQ(function.block_pool().size(), 1);
    EXPECT_TRUE(std::holds_alternative<il::Return>(function.entry()->instructions().back()));
}

TEST(SimplifyCFG, KeepsTheEntryBlock) {
    auto function = test::create_main(sem::S32_TYPE);

    // The entry block only consists of a jump, and the loop has two predecessors, so it can't be merged either
    auto* loop = function.emplace_back("loop");
    auto* body = function.emplace_back("body");
    test::connect(function.entry(), loop);
    test::connect(loop, function.exit(), body);
    test::connect(body, loop);
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    function = test::run_passes<opt::SimplifyCFG>(std::move(function));

    EXPECT_TRUE(function.block_pool().contains("main_entry"));
}

TEST(SimplifyCFG, KeepsAnEndlessLoopWithoutBody) {
    auto function = test::create_main(sem::S32_TYPE);
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    auto* loop = function.emplace_back("loop");
    test::connect(function.entry(), loop);
    test::connect(loop, loop);

    function = test::run_passes<opt::SimplifyCFG>(std::move(function));

    EXPECT_EQ(function.entry()->next(), loop);
    EXPECT_EQ(loop->next(), loop);
}

TEST(SimplifyCFG, FoldsAConstantCondition) {
    for (const bool condition : { true, false }) {
        const auto function = test::run_passes<opt::SimplifyCFG>(create_function(false, il::Immediate(condition)));

        // Only one side is left, which is merged with the entry and the exit.
        EXPECT_EQ(function.block_pool().size(), 1);
        EXPECT_EQ(function.entry(), function.exit());

        const auto& instructions = function.entry()->instructions();
        ASSERT_EQ(instructions.size(), 3);

        const auto& selection = std::get<il::Assign>(instructions[1]);
        EXPECT_EQ(selection.result(), test::RESULT);
        EXPECT_EQ(selection.value(), il::Operand(condition ? test::LEFT_RESULT : test::RIGHT_RESULT));
    }
}

TEST(SimplifyCFG, RemovesAnUnreachableLoop) {
    auto function = test::create_main(sem::S32_TYPE);
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    auto* loop = function.emplace_back("loop");
    auto* body = function.emplace_back("body");
    test::connect(function.entry(), function.exit(), loop, il::Immediate(false));
    test::connect(loop, function.exit(), body);
    test::connect(body, loop);

    function = test::run_passes<opt::SimplifyCFG>(std::move(function));

    EXPECT_EQ(function.block_pool().size(), 1);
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
