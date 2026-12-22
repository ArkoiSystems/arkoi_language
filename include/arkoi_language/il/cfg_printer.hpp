#pragma once

#include <ostream>

#include "arkoi_language/il/analyses.hpp"
#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/dataflow.hpp"

namespace arkoi::il {
/**
 * @brief Prints the control flow graph in the DOT language of Graphviz.
 *
 * Every block is a node with its instructions and the operands that are live at its start and its end.
 */
class CFGPrinter final {
public:
    /**
     * @brief Constructs a `CFGPrinter`.
     *
     * @param output The stream to print to.
     */
    explicit CFGPrinter(std::ostream& output) :
        _output(output) { }

    /**
     * @brief Prints a single graph that contains all functions of a module.
     *
     * @param module The module to print.
     */
    void print(Module& module);

private:
    /**
     * @brief Analyzes the live operands of a function and prints its reachable blocks.
     *
     * @param function The function to print.
     */
    void _print(Function& function);

    /**
     * @brief Prints a block as a node, followed by its outgoing edges.
     *
     * @param block The block to print.
     */
    void _print(BasicBlock& block);

private:
    DataflowAnalysis<BlockLivenessAnalysis> _liveness;
    Function* _current_function{ nullptr };
    std::ostream& _output;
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
