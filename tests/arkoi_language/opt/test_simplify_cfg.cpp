#include <optional>
#include <string>
#include <utility>
#include <variant>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "../../support/print.hpp"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/verifier.hpp"
#include "arkoi_language/opt/simplify_cfg.hpp"

using testing::IsEmpty;
using testing::Pair;
using testing::UnorderedElementsAre;
using namespace arkoi;

static const il::Variable RESULT("result", sem::S32_TYPE, 0);
static const il::Variable LEFT_VALUE("result", sem::S32_TYPE, 1);
static const il::Variable RIGHT_VALUE("result", sem::S32_TYPE, 2);
static const il::Variable UNKNOWN_CONDITION("condition", sem::BOOL_TYPE, 0);

static void connect(il::BasicBlock* from, il::BasicBlock* to) {
    from->emplace_back<il::Goto>(to->label(), std::nullopt);
    from->set_next(to);
}

static void connect(il::BasicBlock* from,
                    il::BasicBlock* next,
                    il::BasicBlock* branch,
                    const il::Operand& condition = UNKNOWN_CONDITION) {
    from->emplace_back<il::If>(condition, next->label(), branch->label(), std::nullopt);
    from->set_next(next);
    from->set_branch(branch);
}

static il::Function simplify(il::Function function) {
    il::Module module;
    auto& simplified = module.emplace_back(std::move(function));

    opt::PassManager optimizations;
    optimizations.add<opt::SimplifyCFG>();
    optimizations.run(module);

    // The PassManager only verifies the function in debug builds.
    EXPECT_THAT(il::Verifier(simplified).verify(), IsEmpty());

    return std::move(simplified);
}

/*
 * The exit block selects the result of both sides, where the right side consists of two blocks:
 *
 *            [   entry   ]
 *           /             \
 *      [left]           [right]
 *          |               |
 *          |          [right_end]
 *           \             /
 *            [   exit    ]
 */
static il::Function create_function(const bool assign_in_right_end, const il::Operand& condition = UNKNOWN_CONDITION) {
    il::Function function("main", std::vector<il::Variable>(), sem::S32_TYPE, sem::CallingConvention::C);

    auto* left = function.emplace_back("left");
    auto* right = function.emplace_back("right");
    auto* right_end = function.emplace_back("right_end");

    connect(function.entry(), right, left, condition);

    left->emplace_back<il::Assign>(LEFT_VALUE, il::Immediate(1), std::nullopt);
    connect(left, function.exit());

    auto* assigning_block = assign_in_right_end ? right_end : right;
    assigning_block->emplace_back<il::Assign>(RIGHT_VALUE, il::Immediate(2), std::nullopt);
    connect(right, right_end);
    connect(right_end, function.exit());

    const il::Phi::Incoming incoming{ { left->label(), LEFT_VALUE }, { right_end->label(), RIGHT_VALUE } };
    function.exit()->emplace_back<il::Phi>(RESULT, incoming, std::nullopt);
    function.exit()->emplace_back<il::Return>(RESULT, std::nullopt);

    return function;
}

static il::Phi::Incoming exit_incoming(const il::Function& function) {
    return std::get<il::Phi>(function.exit()->instructions().front()).incoming();
}

TEST(SimplifyCFG, MergingABlockUpdatesThePhi) {
    const auto function = simplify(create_function(true));

    EXPECT_FALSE(function.block_pool().contains("right_end"));
    EXPECT_THAT(exit_incoming(function), UnorderedElementsAre(Pair("left", LEFT_VALUE), Pair("right", RIGHT_VALUE)));
}

TEST(SimplifyCFG, RemovingAProxyBlockUpdatesThePhi) {
    const auto function = simplify(create_function(false));

    EXPECT_FALSE(function.block_pool().contains("right_end"));
    EXPECT_THAT(exit_incoming(function), UnorderedElementsAre(Pair("left", LEFT_VALUE), Pair("right", RIGHT_VALUE)));
}

TEST(SimplifyCFG, RemovingAProxyBlockWithSeveralPredecessors) {
    il::Function function("main", std::vector<il::Variable>(), sem::S32_TYPE, sem::CallingConvention::C);

    auto* left = function.emplace_back("left");
    auto* right = function.emplace_back("right");
    auto* proxy = function.emplace_back("proxy");

    connect(function.entry(), right, left);
    connect(left, proxy);
    connect(right, proxy);
    connect(proxy, function.exit());

    const il::Phi::Incoming incoming{ { proxy->label(), RESULT } };
    function.exit()->emplace_back<il::Phi>(RESULT, incoming, std::nullopt);
    function.exit()->emplace_back<il::Return>(RESULT, std::nullopt);

    function = simplify(std::move(function));

    EXPECT_FALSE(function.block_pool().contains("proxy"));
    EXPECT_THAT(exit_incoming(function), UnorderedElementsAre(Pair("left", RESULT), Pair("right", RESULT)));
}

TEST(SimplifyCFG, KeepsTheEntryBlock) {
    il::Function function("main", std::vector<il::Variable>(), sem::S32_TYPE, sem::CallingConvention::C);

    // The entry block only consists of a jump, and the loop has two predecessors, so it can't be merged either
    auto* loop = function.emplace_back("loop");
    auto* body = function.emplace_back("body");
    connect(function.entry(), loop);
    connect(loop, function.exit(), body);
    connect(body, loop);
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    function = simplify(std::move(function));

    EXPECT_TRUE(function.block_pool().contains("main_entry"));
}

TEST(SimplifyCFG, KeepsAnEndlessLoopWithoutBody) {
    il::Function function("main", std::vector<il::Variable>(), sem::S32_TYPE, sem::CallingConvention::C);
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    auto* loop = function.emplace_back("loop");
    connect(function.entry(), loop);
    connect(loop, loop);

    function = simplify(std::move(function));

    EXPECT_EQ(function.entry()->next(), loop);
    EXPECT_EQ(loop->next(), loop);
}

TEST(SimplifyCFG, FoldsAConstantCondition) {
    for (const bool condition : { true, false }) {
        const auto function = simplify(create_function(true, il::Immediate(condition)));

        // Only one side is left, which is merged with the entry and the exit.
        EXPECT_EQ(function.block_pool().size(), 1);
        EXPECT_EQ(function.entry(), function.exit());

        const auto& instructions = function.entry()->instructions();
        ASSERT_EQ(instructions.size(), 3);

        const auto& selection = std::get<il::Assign>(instructions[1]);
        EXPECT_EQ(selection.result(), RESULT);
        EXPECT_EQ(selection.value(), il::Operand(condition ? LEFT_VALUE : RIGHT_VALUE));
    }
}

TEST(SimplifyCFG, RemovesUnreachableLoop) {
    il::Function function("main", std::vector<il::Variable>(), sem::S32_TYPE, sem::CallingConvention::C);
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    auto* loop = function.emplace_back("loop");
    auto* body = function.emplace_back("body");
    connect(function.entry(), function.exit(), loop, il::Immediate(false));
    connect(loop, function.exit(), body);
    connect(body, loop);

    function = simplify(std::move(function));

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
