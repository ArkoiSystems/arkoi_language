#include <optional>
#include <utility>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/opt/dead_code_elimination.hpp"

#include "support/il_builder.hpp"
#include "support/passes.hpp"

using testing::ElementsAre;
using namespace arkoi;

static const il::Variable PARAMETER("parameter", sem::S32_TYPE, 0);
static const il::Memory MEMORY("memory", sem::S32_TYPE);

// The entry only jumps to the exit, so every test fills the exit, which returns the parameter if nothing else.
static il::Function create_function() {
    auto function = test::create_main(sem::S32_TYPE, { PARAMETER });
    test::connect(function.entry(), function.exit());
    return function;
}

TEST(DeadCodeElimination, RemovesAnUnusedResult) {
    const il::Variable unused("unused", sem::S32_TYPE, 0);

    auto function = create_function();
    auto* exit = function.exit();
    exit->emplace_back<il::Binary>(unused,
                                   PARAMETER,
                                   il::Binary::Operator::Add,
                                   il::Immediate(1),
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Return>(PARAMETER, std::nullopt);

    const auto optimized = test::run_passes<opt::DeadCodeElimination>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()), ElementsAre("ret $parameter.0"));
}

// The second result is removed first, after which nothing uses the first one anymore.
TEST(DeadCodeElimination, RemovesWhatOnlyRemovedCodeUsed) {
    const il::Variable first("first", sem::S32_TYPE, 0);
    const il::Variable second("second", sem::S32_TYPE, 0);

    auto function = create_function();
    auto* exit = function.exit();
    exit->emplace_back<il::Binary>(first,
                                   PARAMETER,
                                   il::Binary::Operator::Add,
                                   il::Immediate(1),
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Binary>(second,
                                   first,
                                   il::Binary::Operator::Add,
                                   il::Immediate(1),
                                   sem::S32_TYPE,
                                   std::nullopt);
    exit->emplace_back<il::Return>(PARAMETER, std::nullopt);

    const auto optimized = test::run_passes<opt::DeadCodeElimination>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()), ElementsAre("ret $parameter.0"));
}

// The called function can have effects, so the call and its arguments stay even if its result isn't used.
TEST(DeadCodeElimination, KeepsACallWithAnUnusedResult) {
    const il::Variable argument("argument", sem::S32_TYPE, 0);
    const il::Variable result("result", sem::S32_TYPE, 0);

    auto function = create_function();
    auto* exit = function.exit();
    exit->emplace_back<il::Argument>(argument, PARAMETER, std::nullopt);
    exit->emplace_back<il::Call>(result,
                                 "other",
                                 std::vector<il::Operand>{ argument },
                                 sem::CallingConvention::C,
                                 std::nullopt);
    exit->emplace_back<il::Return>(PARAMETER, std::nullopt);

    const auto optimized = test::run_passes<opt::DeadCodeElimination>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()),
                ElementsAre("arg @s32 $parameter.0", "$result.0 @s32 = call[c] other, 1", "ret $parameter.0"));
}

TEST(DeadCodeElimination, RemovesMemoryThatIsNeverLoaded) {
    auto function = create_function();
    auto* exit = function.exit();
    exit->emplace_back<il::Alloca>(MEMORY, std::nullopt);
    exit->emplace_back<il::Store>(MEMORY, il::Immediate(1), std::nullopt);
    exit->emplace_back<il::Return>(PARAMETER, std::nullopt);

    const auto optimized = test::run_passes<opt::DeadCodeElimination>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()), ElementsAre("ret $parameter.0"));
}

TEST(DeadCodeElimination, KeepsMemoryThatIsLoaded) {
    const il::Variable loaded("loaded", sem::S32_TYPE, 0);

    auto function = create_function();
    auto* exit = function.exit();
    exit->emplace_back<il::Alloca>(MEMORY, std::nullopt);
    exit->emplace_back<il::Store>(MEMORY, il::Immediate(1), std::nullopt);
    exit->emplace_back<il::Load>(loaded, MEMORY, std::nullopt);
    exit->emplace_back<il::Return>(loaded, std::nullopt);

    const auto optimized = test::run_passes<opt::DeadCodeElimination>(std::move(function));

    EXPECT_THAT(test::instruction_texts(*optimized.exit()),
                ElementsAre("%memory @s32 = alloca",
                            "%memory @s32 = store 1",
                            "$loaded.0 @s32 = load %memory",
                            "ret $loaded.0"));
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
