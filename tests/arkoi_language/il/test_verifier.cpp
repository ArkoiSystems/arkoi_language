#include <optional>
#include <string>
#include <variant>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/verifier.hpp"

#include "support/il_builder.hpp"

using testing::ElementsAre;
using testing::IsEmpty;
using namespace arkoi;

// The result of a calculation in the left block, and whether it overflowed
static const il::Variable SUM("sum", sem::S32_TYPE, 0);
static const il::Variable OVERFLOWED("overflowed", sem::BOOL_TYPE, 0);
static const il::Variable OVERFLOWED_AGAIN("overflowed", sem::BOOL_TYPE, 1);

/*
 * Every test breaks this valid function in a different way, where the exit block selects the result of both sides:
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
        test::connect(_entry, _right, _left, il::Immediate(true));

        _left->emplace_back<il::Assign>(test::LEFT_RESULT, il::Immediate(1), std::nullopt);
        test::connect(_left, _exit);

        _right->emplace_back<il::Assign>(test::RIGHT_RESULT, il::Immediate(2), std::nullopt);
        test::connect(_right, _exit);

        const il::Phi::Incoming incoming{
            { _left->label(), test::LEFT_RESULT },
            { _right->label(), test::RIGHT_RESULT },
        };
        _exit->emplace_back<il::Phi>(test::RESULT, incoming, std::nullopt);
        _exit->emplace_back<il::Return>(test::RESULT, std::nullopt);
    }

    [[nodiscard]] il::Verifier::Violations verify() const { return il::Verifier(_function).verify(); }

    [[nodiscard]] il::Phi::Incoming& exit_incoming() const {
        return std::get<il::Phi>(_exit->instructions().front()).incoming();
    }

    il::Function _function = test::create_main(sem::S32_TYPE);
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

TEST_F(Verifier, AcceptsAStatusDirectlyAfterItsCalculation) {
    auto& instructions = _left->instructions();
    instructions.insert(instructions.end() - 1,
                        {
                            il::Binary(SUM,
                                       test::LEFT_RESULT,
                                       il::Binary::Operator::Add,
                                       il::Immediate(1),
                                       sem::S32_TYPE,
                                       std::nullopt),
                            il::Status(OVERFLOWED, il::Status::Kind::Overflow, SUM, std::nullopt),
                        });

    EXPECT_THAT(verify(), IsEmpty());
}

TEST_F(Verifier, AcceptsStatusesOfTheSameCalculationInARow) {
    auto& instructions = _left->instructions();
    instructions.insert(instructions.end() - 1,
                        {
                            il::Binary(SUM,
                                       test::LEFT_RESULT,
                                       il::Binary::Operator::Add,
                                       il::Immediate(1),
                                       sem::S32_TYPE,
                                       std::nullopt),
                            il::Status(OVERFLOWED, il::Status::Kind::Overflow, SUM, std::nullopt),
                            il::Status(OVERFLOWED_AGAIN, il::Status::Kind::Overflow, SUM, std::nullopt),
                        });

    EXPECT_THAT(verify(), IsEmpty());
}

TEST_F(Verifier, RejectsAStatusOfAnotherVariableAfterAStatus) {
    auto& instructions = _left->instructions();
    instructions.insert(instructions.end() - 1,
                        {
                            il::Binary(SUM,
                                       test::LEFT_RESULT,
                                       il::Binary::Operator::Add,
                                       il::Immediate(1),
                                       sem::S32_TYPE,
                                       std::nullopt),
                            il::Status(OVERFLOWED, il::Status::Kind::Overflow, SUM, std::nullopt),
                            il::Status(OVERFLOWED_AGAIN, il::Status::Kind::Overflow, test::LEFT_RESULT, std::nullopt),
                        });

    EXPECT_THAT(verify(),
                ElementsAre("Block 'left' has a status of 'result', which doesn't directly follow its calculation."));
}

TEST_F(Verifier, RejectsAStatusAfterAnotherInstruction) {
    auto& instructions = _left->instructions();
    instructions.insert(instructions.end() - 1,
                        {
                            il::Binary(SUM,
                                       test::LEFT_RESULT,
                                       il::Binary::Operator::Add,
                                       il::Immediate(1),
                                       sem::S32_TYPE,
                                       std::nullopt),
                            il::Assign(test::RESULT, il::Immediate(3), std::nullopt),
                            il::Status(OVERFLOWED, il::Status::Kind::Overflow, SUM, std::nullopt),
                        });

    EXPECT_THAT(verify(),
                ElementsAre("Block 'left' has a status of 'sum', which doesn't directly follow its calculation."));
}

TEST_F(Verifier, RejectsAStatusOfADivision) {
    auto& instructions = _left->instructions();
    instructions.insert(instructions.end() - 1,
                        {
                            il::Binary(SUM,
                                       test::LEFT_RESULT,
                                       il::Binary::Operator::Div,
                                       il::Immediate(1),
                                       sem::S32_TYPE,
                                       std::nullopt),
                            il::Status(OVERFLOWED, il::Status::Kind::Overflow, SUM, std::nullopt),
                        });

    EXPECT_THAT(verify(),
                ElementsAre("Block 'left' has a status of 'sum', which doesn't directly follow its calculation."));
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
    exit_incoming().erase(_left->label());
    exit_incoming().emplace("removed", test::LEFT_RESULT);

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
