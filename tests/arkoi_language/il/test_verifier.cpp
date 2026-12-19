#include <optional>
#include <string>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/verifier.hpp"

using testing::ElementsAre;
using testing::IsEmpty;
using namespace arkoi;

static const il::Variable RESULT("result", sem::S32_TYPE, 0);
static const il::Variable LEFT_VALUE("result", sem::S32_TYPE, 1);
static const il::Variable RIGHT_VALUE("result", sem::S32_TYPE, 2);

/**
 * @brief Every test breaks this valid function in a different way, where the exit block selects the result of both
 * sides:
 *
 *        [ main_entry ]
 *         /          \
 *     [left]       [right]
 *         \          /
 *        [ main_exit  ]
 */
class Verifier : public testing::Test {
protected:
    void SetUp() override {
        _entry->emplace_back<il::If>(il::Immediate(true), _right->label(), _left->label(), std::nullopt);
        _entry->set_next(_right);
        _entry->set_branch(_left);

        _left->emplace_back<il::Assign>(LEFT_VALUE, il::Immediate(1), std::nullopt);
        _left->emplace_back<il::Goto>(_exit->label(), std::nullopt);
        _left->set_next(_exit);

        _right->emplace_back<il::Assign>(RIGHT_VALUE, il::Immediate(2), std::nullopt);
        _right->emplace_back<il::Goto>(_exit->label(), std::nullopt);
        _right->set_next(_exit);

        const il::Phi::Incoming incoming{ { _left->label(), LEFT_VALUE }, { _right->label(), RIGHT_VALUE } };
        _exit->emplace_back<il::Phi>(RESULT, incoming, std::nullopt);
        _exit->emplace_back<il::Return>(RESULT, std::nullopt);
    }

    [[nodiscard]] il::Verifier::Violations verify() const { return il::Verifier(_function).verify(); }

    [[nodiscard]] il::Phi::Incoming& exit_incoming() const {
        return std::get<il::Phi>(_exit->instructions().front()).incoming();
    }

    il::Function _function{ "main", std::vector<il::Variable>(), sem::S32_TYPE };
    il::BasicBlock* _left = _function.emplace_back("left");
    il::BasicBlock* _right = _function.emplace_back("right");
    il::BasicBlock* _entry = _function.entry();
    il::BasicBlock* _exit = _function.exit();
};

TEST_F(Verifier, AcceptsAValidFunction) {
    EXPECT_THAT(verify(), IsEmpty());
}

TEST_F(Verifier, RejectsABlockWithoutATerminator) {
    _left->instructions().pop_back();

    EXPECT_THAT(verify(), ElementsAre("Block 'left' doesn't end with a terminator."));
}

TEST_F(Verifier, RejectsAnEmptyBlock) {
    _function.emplace_back("empty");

    EXPECT_THAT(verify(), ElementsAre("Block 'empty' doesn't end with a terminator."));
}

TEST_F(Verifier, RejectsASecondTerminator) {
    _left->emplace_back<il::Goto>(_exit->label(), std::nullopt);

    EXPECT_THAT(verify(), ElementsAre("Block 'left' has more than one terminator."));
}

TEST_F(Verifier, RejectsAnEdgeToADifferentBlock) {
    std::get<il::Goto>(_left->instructions().back()).label() = _right->label();

    EXPECT_THAT(verify(), ElementsAre("Block 'left' jumps to 'right', but its next edge doesn't lead there."));
}

TEST_F(Verifier, RejectsAJumpToAMissingBlock) {
    std::get<il::If>(_entry->instructions().back()).branch() = "missing";

    EXPECT_THAT(verify(), ElementsAre("Block 'main_entry' jumps to 'missing', which doesn't exist."));
}

TEST_F(Verifier, RejectsAnEdgeAfterAReturn) {
    auto* unused = _function.emplace_back("unused");
    unused->emplace_back<il::Return>(il::Immediate(0), std::nullopt);
    _exit->set_next(unused);

    EXPECT_THAT(verify(), ElementsAre("Block 'main_exit' has a next edge that its terminator doesn't use."));
}

TEST_F(Verifier, RejectsAMissingPredecessor) {
    _left->remove_predecessor(_entry);

    EXPECT_THAT(verify(), ElementsAre("Block 'main_entry' is missing in the predecessors of 'left'."));
}

TEST_F(Verifier, RejectsAPredecessorWithoutAnEdge) {
    _left->add_predecessor(_right);

    EXPECT_THAT(verify(), ElementsAre("Block 'left' has the predecessor 'right', which has no edge to it."));
}

TEST_F(Verifier, RejectsARemovedPredecessor) {
    auto* removed = _function.emplace_back("removed");
    _left->add_predecessor(removed);
    ASSERT_TRUE(_function.remove(removed));

    EXPECT_THAT(verify(), ElementsAre("Block 'left' has a predecessor that doesn't exist anymore."));
}

TEST_F(Verifier, RejectsAPhiWithAMissingValue) {
    exit_incoming().erase(_left->label());

    EXPECT_THAT(
        verify(),
        ElementsAre(
            "Block 'main_exit' has a phi for 'result' with values from 'right', but its predecessors are 'left', "
            "'right'."));
}

TEST_F(Verifier, RejectsAPhiWithAnOutdatedLabel) {
    auto entry = exit_incoming().extract(_left->label());
    entry.key() = "removed";
    exit_incoming().insert(std::move(entry));

    EXPECT_THAT(
        verify(),
        ElementsAre(
            "Block 'main_exit' has a phi for 'result' with values from 'removed', 'right', but its predecessors are "
            "'left', 'right'."));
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
