#pragma once

#include <string>
#include <vector>

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/operand.hpp"
#include "arkoi_language/sem/type.hpp"

namespace arkoi::test {
/** @brief A condition whose value isn't known, so neither target of a branch can be removed. */
inline const il::Variable UNKNOWN_CONDITION("condition", sem::BOOL_TYPE, 0);

/** @brief The variable that the exit of a test function selects with a phi. */
inline const il::Variable RESULT("result", sem::S32_TYPE, 0);

/** @brief The version of `RESULT` that the left side of a branch defines. */
inline const il::Variable LEFT_RESULT("result", sem::S32_TYPE, 1);

/** @brief The version of `RESULT` that the right side of a branch defines. */
inline const il::Variable RIGHT_RESULT("result", sem::S32_TYPE, 2);

/**
 * @brief Creates the function `main` with only its entry and its exit, which uses the calling convention of C.
 *
 * @param return_type The type of the value that the function returns.
 * @param parameters The parameters of the function.
 * @return The created function.
 */
[[nodiscard]] il::Function create_main(const sem::Type& return_type, std::vector<il::Variable> parameters = { });

/**
 * @brief Ends a block with a jump to another one, and connects both.
 *
 * @param from The block that jumps.
 * @param to The block that it jumps to.
 */
void connect(il::BasicBlock* from, il::BasicBlock* to);

/**
 * @brief Ends a block with a branch, and connects it with both targets.
 *
 * @param from The block that branches.
 * @param next The block that follows if the condition is false.
 * @param branch The block that follows if the condition is true.
 * @param condition The condition that decides between both targets.
 */
void connect(il::BasicBlock* from,
             il::BasicBlock* next,
             il::BasicBlock* branch,
             const il::Operand& condition = UNKNOWN_CONDITION);

/**
 * @brief Returns the instructions of a block as the IL shows them.
 *
 * @param block The block to read.
 * @return The text of every instruction in the order of the block (e.g. `$result.0 @s32 = 1`).
 */
[[nodiscard]] std::vector<std::string> instruction_texts(const il::BasicBlock& block);
} // namespace arkoi::test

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
