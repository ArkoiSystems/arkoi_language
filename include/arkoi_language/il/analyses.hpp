#pragma once

#include "arkoi_language/il/dataflow.hpp"

namespace arkoi::il {
/**
 * @brief Determines which operands are live at the start and at the end of each block.
 *
 * An operand is live if its current value can still be read later.
 */
class BlockLivenessAnalysis final :
    public DataflowPass<Operand, DataflowDirection::Backward, DataflowGranularity::Block> {
public:
    BlockLivenessAnalysis() = default;

    /**
     * @brief Combines the live operands of all following blocks.
     *
     * @param predecessors The live operands at the start of each following block.
     * @return All operands that are live in at least one of them.
     */
    [[nodiscard]] State merge(const std::vector<State>& predecessors) override;

    /**
     * @brief Returns the state before the analysis starts, where nothing is live.
     *
     * @param function The function that contains the block.
     * @param current The block.
     * @return An empty state.
     */
    [[nodiscard]] State initialize(Function& function, BasicBlock& current) override;

    /**
     * @brief Calculates the live operands at the start of a block.
     *
     * From the last to the first instruction, the written operands are removed and the read ones are added.
     *
     * @param current The block.
     * @param state The live operands at the end of the block.
     * @return The live operands at the start of the block.
     */
    [[nodiscard]] State transfer(BasicBlock& current, const State& state) override;
};

/**
 * @brief Determines which operands are live in front of and behind each instruction.
 *
 * An operand is live if its current value can still be read later. The register allocator uses this to find the
 * variables that can't share a register. The function must not contain a `Phi` anymore.
 */
class InstructionLivenessAnalysis final :
    public DataflowPass<Operand, DataflowDirection::Backward, DataflowGranularity::Instruction> {
public:
    InstructionLivenessAnalysis() = default;

    /**
     * @brief Combines the live operands of all following instructions.
     *
     * @param predecessors The live operands in front of each following instruction.
     * @return All operands that are live in at least one of them.
     */
    [[nodiscard]] State merge(const std::vector<State>& predecessors) override;

    /**
     * @brief Returns the state before the analysis starts, where nothing is live.
     *
     * @param function The function that contains the instruction.
     * @param instruction The instruction.
     * @return An empty state.
     */
    [[nodiscard]] State initialize(Function& function, Instruction& instruction) override;

    /**
     * @brief Calculates the live operands in front of an instruction, and remembers the ones that are live across a
     * `Call`.
     *
     * @param current The instruction, which must not be a `Phi`.
     * @param state The live operands behind the instruction.
     * @return The live operands in front of the instruction.
     */
    [[nodiscard]] State transfer(Instruction& current, const State& state) override;

    /** @brief Returns the operands that are still needed after a call, so it must not overwrite them. */
    [[nodiscard]] auto& live_across_calls(this auto& self) { return self._live_across_calls; }

    /**
     * @brief Checks if an operand is still needed after a call.
     *
     * @param operand The operand to check.
     * @return True if a call must not overwrite the operand.
     */
    [[nodiscard]] bool is_live_across_calls(const Operand& operand) const;

private:
    State _live_across_calls;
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
