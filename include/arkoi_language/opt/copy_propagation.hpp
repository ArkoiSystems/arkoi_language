#pragma once

#include <unordered_map>
#include <unordered_set>

#include "arkoi_language/opt/pass.hpp"

namespace arkoi::opt {
/**
 * @brief Optimization pass that performs copy propagation within basic blocks.
 *
 * `CopyPropagation` tracks variables that are assigned directly from other variables
 * and replaces later uses with the original source variable.
 *
 * Example:
 * `$17.0 = $03.1`
 * `$01.0 = $17.0`
 * `$18.0 = $01.0`
 * becomes:
 * `$18.0 = $03.1`
 *
 * Copies of parameters are kept, as a parameter is bound to its argument register, which is overwritten
 * by the next call.
 *
 * @see Pass, DeadCodeElimination
 */
class CopyPropagation final : public Pass {
public:
    /**
     * @brief Returns the name of the pass.
     */
    [[nodiscard]] std::string name() const override { return "CopyPropagation"; }

    /**
     * @brief No-op for module entry.
     */
    bool enter_module([[maybe_unused]] il::Module& module) override { return false; }

    /**
     * @brief No-op for module exit.
     */
    bool exit_module([[maybe_unused]] il::Module& module) override { return false; }

    /**
     * @brief Collects the parameters of the function, as their copies must be kept.
     *
     * @param function The `il::Function` being optimized.
     * @return False (this step only gathers information).
     */
    bool enter_function(il::Function& function) override;

    /**
     * @brief No-op for function exit.
     */
    bool exit_function([[maybe_unused]] il::Function& function) override { return false; }

    /**
     * @brief Performs copy propagation on the instructions within a basic block.
     *
     * Replaces variables that are copies of others with the original source.
     *
     * @param block The `il::BasicBlock` to optimize.
     * @return True if any operands were replaced, false otherwise.
     */
    bool on_block(il::BasicBlock& block) override;

private:
    /**
     * @brief Attempts to propagate copies into the operands of an instruction.
     *
     * @param target The instruction to modify.
     * @return True if the instruction was modified.
     */
    [[nodiscard]] bool _propagate(il::Instruction& target);

    /**
     * @brief Replaces an operand with its original source if it was a copy.
     *
     * @param operand The operand to potentially replace.
     * @return True if the operand was replaced.
     */
    [[nodiscard]] bool _propagate(il::Operand& operand);

    /**
     * @brief Replaces a variable with its original source if it was a copy.
     *
     * @param variable The variable to potentially replace.
     * @return True if the variable was replaced.
     */
    [[nodiscard]] bool _propagate(il::Variable& variable);

private:
    std::unordered_map<il::Variable, il::Variable> _copy_map;
    std::unordered_set<il::Variable> _parameters;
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
