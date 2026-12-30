#pragma once

#include "arkoi_language/il/analyses.hpp"
#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/utils/interference_graph.hpp"
#include "arkoi_language/x86_64/calling_convention.hpp"
#include "arkoi_language/x86_64/operand.hpp"

namespace arkoi::x86_64 {
/** @brief The register of each variable, independent of the size that is accessed. */
using Mapping = std::unordered_map<il::Variable, Register::Base>;

/** @brief The places that the calling convention requires for the parameters and the arguments of a function. */
struct PreColoring final {
    std::vector<il::Variable> on_stack; ///< The parameters and arguments that are passed on the stack.
    Mapping in_registers;               ///< The parameters and arguments that are passed in registers.
};

/**
 * @brief Assigns the registers that the calling convention requires, before all others are allocated.
 *
 * These are the registers of the function's parameters and of the arguments for every call. Values that don't fit into
 * the argument registers are collected instead, as they must not get a register at all.
 */
class PreColorer final {
public:
    /**
     * @brief Constructs a `PreColorer`.
     *
     * @param function The function whose parameters and arguments get their registers.
     */
    explicit PreColorer(il::Function& function) :
        _function(function) { }

    /**
     * @brief Assigns the registers of the parameters and the arguments, which is only done once.
     *
     * @return The parameters and arguments that are passed in registers or on the stack.
     */
    [[nodiscard]] PreColoring precolor();

private:
    /**
     * @brief Assigns the register of a variable, or remembers that it's passed on the stack.
     *
     * @param variable The parameter or the argument.
     * @param place The place that the calling convention requires.
     */
    void _assign(const il::Variable& variable, const ArgumentPlace& place);

private:
    std::vector<il::Variable> _on_stack;
    il::Function& _function;
    Mapping _in_registers;
};

/**
 * @brief Assigns a register to every variable of a function by coloring a graph.
 *
 * Two variables are connected in the graph if they are needed at the same time, so they must get different registers.
 * Variables that don't get a register are stored on the stack by the `Resolver`.
 */
class RegisterAllocator final {
public:
    /**
     * @brief Constructs a `RegisterAllocator`.
     *
     * @param function The function whose variables get a register.
     */
    explicit RegisterAllocator(il::Function& function) :
        _convention(CallingConvention::of(function.convention())),
        _function(function) { }

    /**
     * @brief Assigns the registers of the function, which is only done once.
     *
     * @return The assigned registers, which don't include the variables that didn't get one.
     */
    [[nodiscard]] Mapping allocate();

private:
    /** @brief Determines which variables are live at each instruction. */
    void _renumber();

    /** @brief Connects all variables that are live at the same time, and assigns the registers of the `PreColorer`. */
    void _build();

    /**
     * @brief Determines the registers that each variable can get.
     *
     * A variable can't get a register that an instruction overwrites while it lives across it, or while the instruction
     * still reads it afterwards (see `Requirements`).
     */
    void _restrict();

    /**
     * @brief Determines the order in which the variables get their registers, where the most difficult ones come first.
     */
    void _simplify();

    /** @brief Assigns a free register to each variable, where the ones without one are skipped. */
    void _select();

    /**
     * @brief Returns the registers of the function's convention for the type of a variable.
     *
     * @param variable The variable.
     * @return The registers, where the ones that a call overwrites come first, as the function has to save the others,
     * and none for a variable that the convention passes on the stack.
     */
    [[nodiscard]] std::vector<Register::Base> _candidates(const il::Variable& variable) const;

private:
    il::DataflowAnalysis<il::InstructionLivenessAnalysis> _analysis;
    std::unordered_map<il::Variable, std::vector<Register::Base>> _allowed;
    utils::InterferenceGraph<il::Variable> _graph;
    const CallingConvention& _convention;
    il::Function& _function;

    std::vector<il::Variable> _coloring_order;
    std::vector<il::Variable> _on_stack;
    Mapping _assigned;
};
} // namespace arkoi::x86_64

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
