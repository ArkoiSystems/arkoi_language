#pragma once

#include <optional>
#include <string>
#include <unordered_set>
#include <vector>

#include "arkoi_language/il/cfg.hpp"

namespace arkoi::il {
/**
 * @brief Checks that the control flow graph of a function is consistent.
 *
 * The jumps, the edges between the blocks and the `Phi` instructions describe the same control flow, thus every
 * modification has to update all of them. The `Verifier` finds the places where they contradict each other:
 * - Every block ends with a terminator, which is the only one of the block.
 * - The edges of a block lead to the targets of its terminator, and both ends of an edge know each other.
 * - Every `Phi` has exactly one value for each predecessor of its block.
 * - Every `Status` directly follows the calculation of its operand or another status of it, as the processor only keeps
 *   the status until the next calculation.
 *
 * A block that isn't a part of the function may already be deleted, thus only its address is used.
 */
class Verifier final {
public:
    /** @brief The descriptions of everything that is wrong with the function. */
    using Violations = std::vector<std::string>;

public:
    /**
     * @brief Constructs a `Verifier`.
     *
     * @param function The function to check, which must outlive the verifier.
     */
    explicit Verifier(const Function& function);

    /**
     * @brief Checks all blocks of the function, including the ones that can't be reached.
     *
     * @return The sorted violations, which are empty if the function is valid.
     */
    [[nodiscard]] Violations verify();

private:
    /**
     * @brief Checks that the last instruction of a block is its only terminator.
     *
     * @param block The block to check.
     * @return True if the block ends with a terminator.
     */
    bool _verify_terminator(const BasicBlock& block);

    /**
     * @brief Checks that the outgoing edges of a block match its terminator.
     *
     * @param block The block to check, which must end with a terminator.
     */
    void _verify_edges(const BasicBlock& block);

    /**
     * @brief Checks a single outgoing edge of a block.
     *
     * @param block The block to check.
     * @param name The name of the edge for the violations.
     * @param target The block that the edge leads to, or nullptr if there is none.
     * @param label The label that the terminator jumps to, or std::nullopt if it doesn't use this edge.
     */
    void _verify_edge(const BasicBlock& block,
                      const std::string& name,
                      const BasicBlock* target,
                      const std::optional<std::string>& label);

    /**
     * @brief Checks that every predecessor of a block still exists and leads to it.
     *
     * @param block The block to check.
     */
    void _verify_predecessors(const BasicBlock& block);

    /**
     * @brief Checks that every `Phi` of a block has a value for each predecessor.
     *
     * @param block The block to check.
     */
    void _verify_phis(const BasicBlock& block);

    /**
     * @brief Checks that every `Status` of a block directly follows the calculation of its operand or another status of
     * it.
     *
     * @param block The block to check.
     */
    void _verify_statuses(const BasicBlock& block);

    /**
     * @brief Adds a violation.
     *
     * @param block The block that violates a rule.
     * @param message What is wrong with the block.
     */
    void _report(const BasicBlock& block, const std::string& message);

private:
    std::unordered_set<const BasicBlock*> _blocks;
    const Function& _function;
    Violations _violations;
};

/**
 * @brief Verifies all functions of a module, or does nothing if the compiler was built without `ENABLE_IL_VERIFIER`.
 *
 * @param module The module to check.
 * @param stage What was done last for the error message (e.g. the name of a pass).
 * @throws utils::InternalError If a function is invalid, as this is always a bug in the compiler.
 */
void verify_module(const Module& module, const std::string& stage);
} // namespace arkoi::il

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
