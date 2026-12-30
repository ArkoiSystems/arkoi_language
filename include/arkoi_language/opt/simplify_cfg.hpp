#pragma once

#include "arkoi_language/opt/pass.hpp"

namespace arkoi::opt {
/**
 * @brief Reduces the number of blocks in a function.
 *
 * - A conditional jump with a constant condition becomes an unconditional one.
 * - A block that can't be reached is removed, except for the exit of the function.
 * - A block that only consists of a jump is skipped, if only other jumps lead to it.
 * - A block with a single predecessor is merged into it, if the predecessor has no other block to continue with.
 */
class SimplifyCFG final : public Pass {
public:
    /** @brief Returns the name of the pass. */
    [[nodiscard]] std::string name() const override { return "SimplifyCFG"; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool enter_module([[maybe_unused]] il::Module& module) override { return false; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool exit_module([[maybe_unused]] il::Module& module) override { return false; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool enter_function([[maybe_unused]] il::Function& function) override { return false; }

    /**
     * @brief Removes the unreachable blocks, or otherwise the first block that isn't needed. The next one follows when
     * the `PassManager` runs the pass again.
     *
     * @param function The function to optimize.
     * @return True if a block was removed.
     */
    bool exit_function([[maybe_unused]] il::Function& function) override;

    /**
     * @brief Replaces the conditional jump of a block if its condition is constant.
     *
     * @param block The block to optimize.
     * @return True if the jump was replaced.
     */
    bool on_block(il::BasicBlock& block) override;

private:
    /**
     * @brief Removes all blocks that can't be reached from the entry.
     *
     * The exit is kept, as the function always needs it, even if an endless loop never gets there.
     *
     * @param function The function to optimize.
     * @return True if a block was removed.
     */
    [[nodiscard]] static bool _remove_unreachable_blocks(il::Function& function);

    /**
     * @brief Connects the predecessors of a block with its target if it only consists of a jump.
     *
     * @param block The block, which must be removed from the function afterwards.
     * @return True if the block isn't needed anymore.
     */
    [[nodiscard]] static bool _remove_proxy_block(il::BasicBlock& block);

    /**
     * @brief Checks if a block only consists of a jump, and if every predecessor can jump to its target directly.
     *
     * A predecessor that ends with an `If` can only do that if the target has no phis.
     *
     * @param block The block to check.
     * @return True if the block can be skipped.
     */
    [[nodiscard]] static bool _is_proxy_block(il::BasicBlock& block);

    /**
     * @brief Moves the instructions of a block into its predecessor if it's the only one.
     *
     * @param function The function that contains the block.
     * @param block The block, which must be removed from the function afterwards.
     * @return True if the block isn't needed anymore.
     */
    [[nodiscard]] static bool _merge_block(il::Function& function, il::BasicBlock& block);

    /**
     * @brief Checks if a block can be merged into its predecessor.
     *
     * The predecessor must be the only one and end with an `il::Goto`. The block itself must not end with an `il::If`.
     *
     * @param block The block to check.
     * @return True if the block can be merged.
     */
    [[nodiscard]] static bool _is_simple_block(const il::BasicBlock& block);
};
} // namespace arkoi::opt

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
