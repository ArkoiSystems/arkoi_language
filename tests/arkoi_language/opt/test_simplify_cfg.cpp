#include <optional>
#include <string>
#include <variant>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/opt/simplify_cfg.hpp"

using testing::Pair;
using testing::UnorderedElementsAre;
using namespace arkoi;

static const il::Variable RESULT("result", sem::S32_TYPE, 0);
static const il::Variable LEFT_VALUE("result", sem::S32_TYPE, 1);
static const il::Variable RIGHT_VALUE("result", sem::S32_TYPE, 2);

static void connect(il::BasicBlock* from, il::BasicBlock* to) {
    from->emplace_back<il::Goto>(to->label(), std::nullopt);
    from->set_next(to);
}

static void simplify(il::Function& function) {
    opt::SimplifyCFG pass;
    while (pass.exit_function(function)) { }
}

/**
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
static il::Function create_function(const bool assign_in_right_end) {
    il::Function function("main", std::vector<il::Variable>(), sem::S32_TYPE);

    auto* left = function.emplace_back("left");
    auto* right = function.emplace_back("right");
    auto* right_end = function.emplace_back("right_end");

    function.entry()->emplace_back<il::If>(il::Immediate(true), right->label(), left->label(), std::nullopt);
    function.entry()->set_next(right);
    function.entry()->set_branch(left);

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

static il::Phi::Incoming exit_incoming(il::Function& function) {
    return std::get<il::Phi>(function.exit()->instructions().front()).incoming();
}

TEST(SimplifyCFG, MergingABlockUpdatesThePhi) {
    auto function = create_function(true);
    simplify(function);

    EXPECT_FALSE(function.block_pool().contains("right_end"));
    EXPECT_THAT(exit_incoming(function), UnorderedElementsAre(Pair("left", LEFT_VALUE), Pair("right", RIGHT_VALUE)));
}

TEST(SimplifyCFG, RemovingAProxyBlockUpdatesThePhi) {
    auto function = create_function(false);
    simplify(function);

    EXPECT_FALSE(function.block_pool().contains("right_end"));
    EXPECT_THAT(exit_incoming(function), UnorderedElementsAre(Pair("left", LEFT_VALUE), Pair("right", RIGHT_VALUE)));
}

TEST(SimplifyCFG, RemovingAProxyBlockWithSeveralPredecessors) {
    il::Function function("main", std::vector<il::Variable>(), sem::S32_TYPE);

    auto* left = function.emplace_back("left");
    auto* right = function.emplace_back("right");
    auto* proxy = function.emplace_back("proxy");

    function.entry()->emplace_back<il::If>(il::Immediate(true), right->label(), left->label(), std::nullopt);
    function.entry()->set_next(right);
    function.entry()->set_branch(left);

    // Both blocks need an instruction, as they would be proxy blocks otherwise
    left->emplace_back<il::Assign>(LEFT_VALUE, il::Immediate(1), std::nullopt);
    right->emplace_back<il::Assign>(RIGHT_VALUE, il::Immediate(2), std::nullopt);
    connect(left, proxy);
    connect(right, proxy);
    connect(proxy, function.exit());

    const il::Phi::Incoming incoming{ { proxy->label(), RESULT } };
    function.exit()->emplace_back<il::Phi>(RESULT, incoming, std::nullopt);
    function.exit()->emplace_back<il::Return>(RESULT, std::nullopt);

    simplify(function);

    EXPECT_FALSE(function.block_pool().contains("proxy"));
    EXPECT_THAT(exit_incoming(function), UnorderedElementsAre(Pair("left", RESULT), Pair("right", RESULT)));
}

TEST(SimplifyCFG, KeepsTheEntryBlock) {
    il::Function function("main", std::vector<il::Variable>(), sem::S32_TYPE);

    // The exit block has two predecessors, so it can't be merged into the entry block
    connect(function.entry(), function.exit());
    auto* other = function.emplace_back("other");
    connect(other, function.exit());
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    simplify(function);

    EXPECT_TRUE(function.block_pool().contains("main_entry"));
}
