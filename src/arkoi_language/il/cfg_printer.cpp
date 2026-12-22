#include "arkoi_language/il/cfg_printer.hpp"

#include <print>

using namespace arkoi::il;

void CFGPrinter::print(Module& module) {
    std::println(_output, "digraph CFG {{");

    std::println(_output, "\tgraph [fontname = \"Monospace\"];");
    std::println(_output, "\tnode  [fontname = \"Monospace\", shape=box, style=filled, margin=0.1];");
    std::println(_output, "\tedge  [fontname = \"Monospace\"];");

    std::println(_output, "\tbgcolor = \"#f7f7f7\";");
    std::println(_output, "\tsplines = false;\n");

    for (auto& function : module) {
        _print(function);
    }

    std::println(_output, "}}");
}

void CFGPrinter::_print(Function& function) {
    _current_function = &function;
    _liveness.run(function);

    for (auto& block : function) {
        _print(block);
    }
}

void CFGPrinter::_print(BasicBlock& block) {
    std::print(_output, "\t{} [label=\"", block.label());

    if (_current_function->entry() == &block) {
        std::print(_output, "{}:\\l", _current_function->signature());
    } else {
        std::print(_output, "{}:\\l", block.label());
    }

    for (auto& instruction : block.instructions()) {
        std::print(_output, " {}\\l", instruction);
    }

    std::print(_output, "\\l");

    std::print(_output, "IN:  {{ ");
    for (const auto& in : _liveness.in().at(&block)) {
        std::print(_output, "{} ", in);
    }
    std::print(_output, "}}\\l");
    std::print(_output, "OUT: {{ ");
    for (const auto& out : _liveness.out().at(&block)) {
        std::print(_output, "{} ", out);
    }
    std::print(_output, "}}\\l");

    std::println(_output, "\"];");

    if (block.next()) {
        std::println(_output, "\t{} -> {} [label=\"Next\"];", block.label(), block.next()->label());
    }

    if (block.branch()) {
        std::println(_output, "\t{} -> {} [label=\"Branch\"];", block.label(), block.branch()->label());
    }
}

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
