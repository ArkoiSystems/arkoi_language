#pragma once

#include "arkoi_language/opt/pass.hpp"

namespace arkoi::opt {
/**
 * @brief Replaces variables that contain a constant with the constant itself.
 *
 * For example, `$02.0 = $01.0` becomes `$02.0 = 5` after `$01.0 = 5`. After the SSA promotion, every variable has a
 * single assignment that comes before all its usages, so a constant holds in every block of the function.
 */
class ConstantPropagation final : public Pass {
public:
    /** @brief Returns the name of the pass. */
    [[nodiscard]] std::string name() const override { return "ConstantPropagation"; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool enter_module([[maybe_unused]] il::Module& module) override { return false; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool exit_module([[maybe_unused]] il::Module& module) override { return false; }

    /** @brief Forgets the constants of the previous function. */
    bool enter_function([[maybe_unused]] il::Function& function) override;

    /** @brief Does nothing, as the pass has no work to do here. */
    bool exit_function([[maybe_unused]] il::Function& function) override { return false; }

    /**
     * @brief Replaces all variables of a block whose value is a known constant.
     *
     * @param block The block to optimize.
     * @return True if the block was changed.
     */
    bool on_block(il::BasicBlock& block) override;

private:
    /**
     * @brief Replaces the operands of an instruction that are known constants.
     *
     * @param target The instruction to change.
     * @return True if an operand was replaced.
     */
    [[nodiscard]] bool _propagate(il::Instruction& target);

    /**
     * @brief Replaces an operand if it's a known constant.
     *
     * @param operand The operand to change.
     * @return True if the operand was replaced.
     */
    [[nodiscard]] bool _propagate(il::Operand& operand);

private:
    std::unordered_map<il::Operand, il::Immediate> _constants;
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
