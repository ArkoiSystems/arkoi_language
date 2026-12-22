#include <cstdint>
#include <optional>
#include <variant>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/ssa.hpp"
#include "arkoi_language/il/verifier.hpp"

#include "support/il_builder.hpp"
#include "support/print.hpp"

using testing::ElementsAre;
using testing::IsEmpty;
using testing::Pair;
using testing::UnorderedElementsAre;
using namespace arkoi;

static const il::Variable PARAMETER("parameter", sem::BOOL_TYPE, 0);
static const il::Variable LOADED("loaded", sem::S32_TYPE, 0);
static const il::Memory MEMORY("value", sem::S32_TYPE);

static constexpr int32_t STORED = 5;
static constexpr int32_t LIMIT = 10;

// The promotion turns a store into an assignment, which is the first instruction in all of these blocks.
static const il::Variable& stored_by(const il::BasicBlock* block) {
    return std::get<il::Assign>(block->instructions().front()).result();
}

// Every test starts with `main`, whose entry allocates the memory.
class SSAPromoter : public testing::Test {
protected:
    void SetUp() override { _entry->emplace_back<il::Alloca>(MEMORY, std::nullopt); }

    /*
     * Both sides store another value into the memory, which the exit loads if `load_in_exit` is set:
     *
     *        [ main_entry ]
     *         /          \
     *     [left]       [right]
     *         \          /
     *        [ main_exit  ]
     */
    void create_diamond(const bool load_in_exit) {
        _left = _function.emplace_back("left");
        _right = _function.emplace_back("right");
        test::connect(_entry, _right, _left, PARAMETER);

        _left->emplace_back<il::Store>(MEMORY, il::Immediate(1), std::nullopt);
        test::connect(_left, _exit);

        _right->emplace_back<il::Store>(MEMORY, il::Immediate(2), std::nullopt);
        test::connect(_right, _exit);

        if (load_in_exit) {
            _exit->emplace_back<il::Load>(LOADED, MEMORY, std::nullopt);
            _exit->emplace_back<il::Return>(LOADED, std::nullopt);
        } else {
            _exit->emplace_back<il::Return>(il::Immediate(0), std::nullopt);
        }
    }

    void promote() {
        il::SSAPromoter(_function).promote();
        EXPECT_THAT(il::Verifier(_function).verify(), IsEmpty());
    }

    il::Function _function = test::create_main(sem::S32_TYPE, { PARAMETER });
    il::BasicBlock* _entry = _function.entry();
    il::BasicBlock* _exit = _function.exit();
    il::BasicBlock* _right{ };
    il::BasicBlock* _left{ };
};

// The phis are lowered after the promotion, so these tests start with the diamond of the promotion.
class PhiLowerer : public SSAPromoter { };

TEST_F(SSAPromoter, ReplacesMemoryWithVariables) {
    _entry->emplace_back<il::Store>(MEMORY, il::Immediate(STORED), std::nullopt);
    _entry->emplace_back<il::Load>(LOADED, MEMORY, std::nullopt);
    test::connect(_entry, _exit);
    _exit->emplace_back<il::Return>(LOADED, std::nullopt);

    promote();

    EXPECT_THAT(test::instruction_texts(*_entry),
                ElementsAre("$value.0 @s32 = 5", "$loaded.0 @s32 = $value.0", "goto main_exit"));
}

TEST_F(SSAPromoter, PlacesAPhiWhereTwoValuesMeet) {
    create_diamond(true);
    promote();

    ASSERT_EQ(_exit->instructions().size(), 3);
    const auto& phi = std::get<il::Phi>(_exit->instructions()[0]);
    EXPECT_THAT(phi.incoming(), UnorderedElementsAre(Pair("left", stored_by(_left)), Pair("right", stored_by(_right))));

    const auto& load = std::get<il::Assign>(_exit->instructions()[1]);
    EXPECT_EQ(load.result(), LOADED);
    EXPECT_EQ(load.value(), il::Operand(phi.result()));
}

// The phi would select a value that nothing uses anymore.
TEST_F(SSAPromoter, PlacesNoPhiIfNothingLoadsTheValueAfterwards) {
    create_diamond(false);
    promote();

    EXPECT_THAT(test::instruction_texts(*_exit), ElementsAre("ret 0"));
}

TEST_F(SSAPromoter, PlacesAPhiAtTheHeaderOfALoop) {
    const il::Variable condition("condition", sem::BOOL_TYPE, 0);
    const il::Variable current("current", sem::S32_TYPE, 0);
    const il::Variable next("next", sem::S32_TYPE, 0);

    /*
     *     [ main_entry ] --> [ header ] --> [ main_exit ]
     *                         |      ^
     *                         v      |
     *                         [ body ]
     */
    auto* header = _function.emplace_back("header");
    auto* body = _function.emplace_back("body");

    _entry->emplace_back<il::Store>(MEMORY, il::Immediate(0), std::nullopt);
    test::connect(_entry, header);

    header->emplace_back<il::Load>(current, MEMORY, std::nullopt);
    header->emplace_back<il::Binary>(condition,
                                     current,
                                     il::Binary::Operator::LessThan,
                                     il::Immediate(LIMIT),
                                     sem::S32_TYPE,
                                     std::nullopt);
    test::connect(header, _exit, body, condition);

    body->emplace_back<il::Binary>(next,
                                   current,
                                   il::Binary::Operator::Add,
                                   il::Immediate(1),
                                   sem::S32_TYPE,
                                   std::nullopt);
    body->emplace_back<il::Store>(MEMORY, next, std::nullopt);
    test::connect(body, header);

    _exit->emplace_back<il::Return>(current, std::nullopt);

    promote();

    const auto& phi = std::get<il::Phi>(header->instructions().front());
    const auto& stored_in_body = std::get<il::Assign>(body->instructions()[1]).result();
    EXPECT_THAT(phi.incoming(),
                UnorderedElementsAre(Pair("main_entry", stored_by(_entry)), Pair("body", stored_in_body)));
}

TEST_F(PhiLowerer, ReplacesAPhiWithCopiesInItsPredecessors) {
    create_diamond(true);
    promote();

    const auto selected = std::get<il::Phi>(_exit->instructions().front()).result();
    il::PhiLowerer(_function).lower();

    EXPECT_EQ(_exit->instructions().size(), 2);
    for (const auto* block : { _left, _right }) {
        ASSERT_EQ(block->instructions().size(), 3) << block->label();

        const auto& copy = std::get<il::Assign>(block->instructions()[1]);
        EXPECT_EQ(copy.result(), selected) << block->label();
        EXPECT_EQ(copy.value(), il::Operand(stored_by(block))) << block->label();
        EXPECT_TRUE(std::holds_alternative<il::Goto>(block->instructions().back())) << block->label();
    }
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
