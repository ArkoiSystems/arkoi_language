#pragma once

#include <set>
#include <stack>

#include "arkoi_language/il/analyses.hpp"
#include "arkoi_language/il/cfg.hpp"

namespace arkoi::il {
/**
 * @brief Replaces the memory of variables with the static single assignment form.
 *
 * Every `Store` becomes an `Assign` to a new version of the variable and every `Load` reads the version that is valid
 * at this place. Where several versions meet, a `Phi` selects the one of the executed predecessor. The `Alloca`
 * instructions aren't needed anymore and get removed.
 */
class SSAPromoter final {
public:
    /**
     * @brief Constructs an `SSAPromoter` and collects the variables that can be promoted.
     *
     * @param function The function whose variables get promoted.
     */
    explicit SSAPromoter(Function& function);

    /** @brief Places the `Phi` instructions and replaces all usages of the variables with their versions. */
    void promote();

private:
    /**
     * @brief Collects the variables that are reserved by an `Alloca`.
     *
     * @return The names of the variables.
     * @throws utils::InternalError If a variable is reserved more than once.
     */
    [[nodiscard]] std::set<std::string> _collect_candidates() const;

    /**
     * @brief Places an empty `Phi` for a variable wherever several of its versions can meet and its value is still
     * read.
     *
     * Without the second condition, a `Phi` could select a version that was never assigned on one of the paths.
     *
     * @param candidate The name of the variable.
     */
    void _place_phi_nodes(const std::string& candidate) const;

    /**
     * @brief Replaces the memory accesses of a block with versions of the variables, then continues with the blocks it
     * dominates.
     *
     * @param block The block to rename.
     * @param visited The blocks that are already renamed.
     */
    void _rename(BasicBlock* block, std::unordered_set<BasicBlock*>& visited);

private:
    std::unordered_map<BasicBlock*, std::vector<BasicBlock*>> _children;
    DataflowAnalysis<BlockLivenessAnalysis> _liveness;
    DominatorTree::Frontiers _frontiers;
    Function& _function;

    std::unordered_map<std::string, std::stack<size_t>> _stacks;
    std::unordered_map<std::string, size_t> _counters;
    std::set<std::string> _candidates;
};

/**
 * @brief Replaces the `Phi` instructions of a function, as they don't exist on real hardware.
 *
 * Every predecessor assigns its own value to the result of the `Phi` before it jumps to the block.
 */
class PhiLowerer final {
public:
    /**
     * @brief Constructs a `PhiLowerer`.
     *
     * @param function The function whose `Phi` instructions get replaced.
     */
    explicit PhiLowerer(Function& function);

    /** @brief Inserts the assignments into the predecessors and removes all `Phi` instructions. */
    void lower() const;

private:
    Function& _function;
};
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
