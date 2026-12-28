#pragma once

#include <unordered_map>

#include "arkoi_language/opt/pass.hpp"

namespace arkoi::opt {
/**
 * @brief Removes instructions whose result is never used in the function.
 *
 * Calls, their arguments and `il::Phi` instructions are always kept, as are instructions without a result, such as
 * jumps.
 */
class DeadCodeElimination final : public Pass {
public:
    /** @brief Returns the name of the pass. */
    [[nodiscard]] std::string name() const override { return "DeadCodeElimination"; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool enter_module([[maybe_unused]] il::Module& module) override { return false; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool exit_module([[maybe_unused]] il::Module& module) override { return false; }

    /**
     * @brief Collects all operands that are read anywhere in the function.
     *
     * @param function The function to optimize.
     * @return Always false, as nothing is changed.
     */
    bool enter_function(il::Function& function) override;

    /** @brief Does nothing, as the pass has no work to do here. */
    bool exit_function([[maybe_unused]] il::Function& function) override { return false; }

    /**
     * @brief Removes the instructions of a block whose result is never read.
     *
     * @param block The block to optimize.
     * @return True if an instruction was removed.
     */
    bool on_block(il::BasicBlock& block) override;

private:
    std::unordered_map<il::Operand, size_t> _use_counts;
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
