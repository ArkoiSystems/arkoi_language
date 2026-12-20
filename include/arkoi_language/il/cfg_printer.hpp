#pragma once

#include "arkoi_language/il/analyses.hpp"
#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/dataflow.hpp"
#include "arkoi_language/il/il_printer.hpp"
#include "arkoi_language/il/visitor.hpp"

namespace arkoi::il {
/**
 * @brief Prints the control flow graph in the DOT language of Graphviz.
 *
 * Every block is a node with its instructions and the operands that are live at its start and its end.
 */
class CFGPrinter final : Visitor {
public:
    /**
     * @brief Constructs a `CFGPrinter`.
     *
     * @param output The stream to print to.
     */
    explicit CFGPrinter(std::ostream& output) :
        _output(output),
        _printer(output) { }

    /** @brief Prints a single graph that contains all functions. */
    void visit(Module& module) override;

private:
    /** @brief Analyzes the live operands of the function and prints its reachable blocks. */
    void visit(Function& function) override;

    /** @brief Prints the block as a node, followed by its outgoing edges. */
    void visit(BasicBlock& block) override;

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Return& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Binary& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Cast& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Argument& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Call& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Goto& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Unreachable& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(If& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Alloca& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Store& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Load& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Phi& instruction) override { _printer.visit(instruction); }

    /** @brief Prints the instruction with the `ILPrinter`. */
    void visit(Assign& instruction) override { _printer.visit(instruction); }

private:
    DataflowAnalysis<BlockLivenessAnalysis> _liveness;
    Function* _current_function{ nullptr };
    std::ostream& _output;
    ILPrinter _printer;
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
