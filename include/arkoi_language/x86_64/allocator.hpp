#pragma once

#include <set>

#include "arkoi_language/il/analyses.hpp"
#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/utils/interference_graph.hpp"
#include "arkoi_language/x86_64/operand.hpp"

namespace arkoi::x86_64 {
/** @brief The register of each variable, independent of the size that is accessed. */
using Mapping = std::unordered_map<il::Variable, Register::Base>;

/**
 * @brief Assigns the registers that the calling convention requires, before all others are allocated.
 *
 * These are the registers of the function's parameters and of the arguments for every call. Values that don't fit into
 * the argument registers are skipped, as they are passed on the stack.
 */
class PreColorer final : il::Visitor {
public:
    /**
     * @brief Constructs a `PreColorer`.
     *
     * @param function The function whose parameters and arguments get their registers.
     */
    explicit PreColorer(il::Function& function) :
        _function(function) { }

    /** @brief Assigns the registers of the function. */
    void run();

    /** @brief Returns a copy of the assigned registers. */
    [[nodiscard]] auto assigned(this auto& self) { return self._assigned; }

    /**
     * @brief Returns the register that contains the result of a function.
     *
     * @param target The return type of the function.
     * @return `XMM0` for a floating-point type and `RAX` for all others, with the size of the type.
     */
    [[nodiscard]] static Register return_register(const sem::Type& target);

private:
    /** @brief Does nothing, as only a single function is processed. */
    void visit([[maybe_unused]] il::Module& module) override { }

    /** @brief Assigns the registers of the parameters, then visits all blocks that can be reached. */
    void visit(il::Function& function) override;

    /** @brief Visits all instructions of the block. */
    void visit([[maybe_unused]] il::BasicBlock& block) override;

    /** @brief Does nothing, as the generator moves the value to the required register. */
    void visit([[maybe_unused]] il::Return& instruction) override { }

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::Binary& instruction) override { }

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::Cast& instruction) override { }

    /** @brief Assigns the next free argument register, or none if the argument is passed on the stack. */
    void visit(il::Argument& argument) override;

    /** @brief Frees the argument registers for the next call. */
    void visit(il::Call& instruction) override;

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::If& instruction) override { }

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::Goto& instruction) override { }

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::Alloca& instruction) override { }

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::Store& instruction) override { }

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::Load& instruction) override { }

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::Phi& instruction) override { }

    /** @brief Does nothing, as no specific register is required. */
    void visit([[maybe_unused]] il::Assign& instruction) override { }

private:
    il::Function& _function;
    Mapping _assigned;

    size_t _floating{ };
    size_t _integer{ };
};

/**
 * @brief Assigns a register to every variable of a function by coloring a graph.
 *
 * Two variables are connected in the graph if they are needed at the same time, so they must get different registers.
 * Variables that don't get a register have to be spilled to the stack, which isn't implemented for single variables
 * yet.
 */
class RegisterAllocator {
public:
    /**
     * @brief Constructs a `RegisterAllocator`.
     *
     * @param function The function whose variables get a register.
     */
    explicit RegisterAllocator(il::Function& function) :
        _function(function) { }

    /**
     * @brief Assigns the registers of the function.
     *
     * If a single variable has to be spilled, no variable keeps its register.
     */
    void run();

    /** @brief Returns the assigned registers. */
    [[nodiscard]] auto& assigned(this auto& self) { return self._assigned; }

    /** @brief Returns the variables that have to be spilled, which are always empty after `run()`. */
    [[nodiscard]] auto& spilled(this auto& self) { return self._spilled; }

private:
    /** @brief Discards all results. */
    void _cleanup();

    /** @brief Determines which variables are live at each instruction. */
    void _renumber();

    /** @brief Connects all variables that are live at the same time, and assigns the registers of the `PreColorer`. */
    void _build();

    /**
     * @brief Determines the order in which the variables get their registers, where the most difficult ones come first.
     */
    void _simplify();

    /** @brief Assigns a free register to each variable, or marks it as spilled if there is none. */
    void _select();

    /** @brief Does nothing yet, but has to move the spilled variables to the stack. */
    void _rewrite();

private:
    std::shared_ptr<il::InstructionLivenessAnalysis> _liveness_analysis;
    il::DataflowAnalysis<il::InstructionLivenessAnalysis> _analysis;
    utils::InterferenceGraph<il::Variable> _graph;
    il::Function& _function;

    std::vector<il::Variable> _stack;
    std::set<il::Variable> _spilled;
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
