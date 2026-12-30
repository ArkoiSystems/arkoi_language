#include <algorithm>
#include <optional>
#include <variant>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/analyses.hpp"
#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/dataflow.hpp"

#include "support/il_builder.hpp"
#include "support/print.hpp"

using testing::Contains;
using testing::IsEmpty;
using testing::Not;
using testing::UnorderedElementsAre;
using namespace arkoi;

static const il::Variable PARAMETER("parameter", sem::S32_TYPE, 0);
static const il::Variable VALUE("value", sem::S32_TYPE, 0);

// The value is computed in the entry, passes through the middle and is only used by the exit.
TEST(BlockLivenessAnalysis, KeepsAVariableLiveUntilItsLastUse) {
    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    auto* middle = function.emplace_back("middle");

    auto* entry = function.entry();
    entry->emplace_back<il::Binary>(VALUE,
                                    PARAMETER,
                                    il::Binary::Operator::Add,
                                    il::Immediate(1),
                                    sem::S32_TYPE,
                                    std::nullopt);
    test::connect(entry, middle);
    test::connect(middle, function.exit());
    function.exit()->emplace_back<il::Return>(VALUE, std::nullopt);

    il::DataflowAnalysis<il::BlockLivenessAnalysis> liveness;
    liveness.run(function);

    EXPECT_THAT(liveness.in().at(entry), UnorderedElementsAre(il::Operand(PARAMETER)));
    EXPECT_THAT(liveness.out().at(entry), UnorderedElementsAre(il::Operand(VALUE)));
    EXPECT_THAT(liveness.in().at(middle), UnorderedElementsAre(il::Operand(VALUE)));
    EXPECT_THAT(liveness.in().at(function.exit()), UnorderedElementsAre(il::Operand(VALUE)));
    EXPECT_THAT(liveness.out().at(function.exit()), IsEmpty());
}

// The loop uses the value in every iteration, so it stays live along the edge back to the header.
TEST(BlockLivenessAnalysis, KeepsAVariableLiveAroundALoop) {
    /*
     *     [ main_entry ] --> [ header ] --> [ main_exit ]
     *                         |      ^
     *                         v      |
     *                         [ body ]
     */
    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    auto* header = function.emplace_back("header");
    auto* body = function.emplace_back("body");

    auto* entry = function.entry();
    entry->emplace_back<il::Binary>(VALUE,
                                    PARAMETER,
                                    il::Binary::Operator::Add,
                                    il::Immediate(1),
                                    sem::S32_TYPE,
                                    std::nullopt);
    test::connect(entry, header);
    test::connect(header, function.exit(), body);

    const il::Variable doubled("doubled", sem::S32_TYPE, 0);
    body->emplace_back<il::Binary>(doubled, VALUE, il::Binary::Operator::Add, VALUE, sem::S32_TYPE, std::nullopt);
    test::connect(body, header);

    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    il::DataflowAnalysis<il::BlockLivenessAnalysis> liveness;
    liveness.run(function);

    EXPECT_THAT(liveness.in().at(header), Contains(il::Operand(VALUE)));
    EXPECT_THAT(liveness.out().at(body), Contains(il::Operand(VALUE)));
    EXPECT_THAT(liveness.in().at(function.exit()), Not(Contains(il::Operand(VALUE))));
}

// Behind the call, only the value and the result are still needed.
TEST(InstructionLivenessAnalysis, KeepsTheVariablesUsedAfterACallLiveBehindIt) {
    const il::Variable argument("argument", sem::S32_TYPE, 0);
    const il::Variable result("result", sem::S32_TYPE, 0);
    const il::Variable sum("sum", sem::S32_TYPE, 0);

    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());

    auto* exit = function.exit();
    exit->emplace_back<il::Binary>(VALUE,
                                   PARAMETER,
                                   il::Binary::Operator::Add,
                                   il::Immediate(1),
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Argument>(argument, PARAMETER, std::nullopt);
    exit->emplace_back<il::Call>(result,
                                 "other",
                                 std::vector<il::Operand>{ argument },
                                 sem::CallingConvention::C,
                                 std::nullopt);
    exit->emplace_back<il::Binary>(sum, VALUE, il::Binary::Operator::Add, result, sem::S32_TYPE, std::nullopt);
    exit->emplace_back<il::Return>(sum, std::nullopt);

    il::DataflowAnalysis<il::InstructionLivenessAnalysis> analysis;
    analysis.run(function);

    const auto call = std::ranges::find_if(analysis.out(), [](const auto& entry) {
        return std::holds_alternative<il::Call>(*entry.first);
    });
    ASSERT_NE(call, analysis.out().end());
    EXPECT_THAT(call->second, UnorderedElementsAre(il::Operand(VALUE), il::Operand(result)));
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
