#include <string>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"

#include "support/il_builder.hpp"

using testing::ElementsAre;
using testing::IsEmpty;
using testing::UnorderedElementsAre;
using namespace arkoi;

/*
 * Creates a function without instructions whose blocks are connected like this:
 *
 *                  [   entry   ]
 *                 /            \
 *          [next_1]             [branch_1]
 *         /       \                 |
 * [next_2]         [branch_2]       |
 *        \               |      /--/
 *         \-------\      |     /
 *                  [   exit   ]
 */
static il::Function create_example_cfg() {
    auto function = test::create_main(sem::S32_TYPE);

    auto* next_1_block = function.emplace_back("next_1");
    auto* next_2_block = function.emplace_back("next_2");
    auto* branch_2_block = function.emplace_back("branch_2");
    auto* branch_1_block = function.emplace_back("branch_1");

    test::connect(function.entry(), next_1_block, branch_1_block);
    test::connect(next_1_block, next_2_block, branch_2_block);
    test::connect(branch_1_block, function.exit());
    test::connect(next_2_block, function.exit());
    test::connect(branch_2_block, function.exit());

    return function;
}

template <typename Blocks>
static std::vector<std::string> labels_of(const Blocks& blocks) {
    std::vector<std::string> labels;
    labels.reserve(blocks.size());
    for (const auto* block : blocks) {
        labels.push_back(block->label());
    }

    return labels;
}

static std::vector<std::string> traverse(const il::Function& function, il::BlockTraversal::DFSOrder order) {
    return labels_of(il::BlockTraversal::build(function.entry(), order).blocks);
}

TEST(Function, IteratesOverTheBlocksInPreOrder) {
    const auto function = create_example_cfg();

    std::vector<std::string> labels;
    for (const auto& block : function) {
        labels.push_back(block.label());
    }

    EXPECT_THAT(labels, ElementsAre("main_entry", "next_1", "next_2", "main_exit", "branch_2", "branch_1"));
}

TEST(BlockTraversal, OrdersTheBlocksInPreOrder) {
    const auto function = create_example_cfg();

    EXPECT_THAT(traverse(function, il::BlockTraversal::DFSOrder::PreOrder),
                ElementsAre("main_entry", "next_1", "next_2", "main_exit", "branch_2", "branch_1"));
}

TEST(BlockTraversal, OrdersTheBlocksInReversePreOrder) {
    const auto function = create_example_cfg();

    EXPECT_THAT(traverse(function, il::BlockTraversal::DFSOrder::ReversePreOrder),
                ElementsAre("branch_1", "branch_2", "main_exit", "next_2", "next_1", "main_entry"));
}

TEST(BlockTraversal, OrdersTheBlocksInPostOrder) {
    const auto function = create_example_cfg();

    EXPECT_THAT(traverse(function, il::BlockTraversal::DFSOrder::PostOrder),
                ElementsAre("main_exit", "next_2", "branch_2", "next_1", "branch_1", "main_entry"));
}

TEST(BlockTraversal, OrdersTheBlocksInReversePostOrder) {
    const auto function = create_example_cfg();

    EXPECT_THAT(traverse(function, il::BlockTraversal::DFSOrder::ReversePostOrder),
                ElementsAre("main_entry", "branch_1", "next_1", "branch_2", "next_2", "main_exit"));
}

TEST(DominatorTree, ComputesTheImmediateDominators) {
    auto function = create_example_cfg();
    const auto immediates = il::DominatorTree::compute_immediates(function);

    const auto immediate_of = [&](const std::string& label) -> const std::string& {
        return immediates.at(function.block_pool()[label].get())->label();
    };

    EXPECT_EQ(immediate_of("branch_1"), "main_entry");
    EXPECT_EQ(immediate_of("next_1"), "main_entry");
    EXPECT_EQ(immediate_of("branch_2"), "next_1");
    EXPECT_EQ(immediate_of("next_2"), "next_1");
    EXPECT_EQ(immediate_of("main_exit"), "main_entry");
}

TEST(DominatorTree, ComputesTheDominanceFrontiers) {
    auto function = create_example_cfg();
    const auto frontiers = il::DominatorTree::compute_frontiers(function);

    const auto frontier_of = [&](const std::string& label) {
        return labels_of(frontiers.at(function.block_pool()[label].get()));
    };

    EXPECT_THAT(frontier_of("main_entry"), IsEmpty());
    EXPECT_THAT(frontier_of("next_1"), UnorderedElementsAre("main_exit"));
    EXPECT_THAT(frontier_of("branch_1"), UnorderedElementsAre("main_exit"));
    EXPECT_THAT(frontier_of("next_2"), UnorderedElementsAre("main_exit"));
    EXPECT_THAT(frontier_of("branch_2"), UnorderedElementsAre("main_exit"));
    EXPECT_THAT(frontier_of("main_exit"), IsEmpty());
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
