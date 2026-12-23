#include "arkoi_language/il/cfg_view.hpp"

#include <format>

#include "arkoi_language/il/analyses.hpp"
#include "arkoi_language/il/dataflow.hpp"

using namespace arkoi::il;
using namespace arkoi;

// A label of DOT ends at its next quote and reads backslashes as escape sequences, so both are escaped in each line,
// which then ends with \l to align it to the left.
static std::string dot_line(const std::string& line) {
    std::string escaped;
    escaped.reserve(line.size());
    for (const auto character : line) {
        if (character == '"' || character == '\\') {
            escaped += '\\';
        }
        escaped += character;
    }
    return escaped + "\\l";
}

static std::string operands_text(const BlockLivenessAnalysis::State& operands) {
    std::string text;
    for (const auto& operand : operands) {
        text += std::format("{} ", operand);
    }
    return text;
}

static std::string
block_text(const Function& function, BasicBlock& block, const DataflowAnalysis<BlockLivenessAnalysis>& liveness) {
    auto text = std::format("\t{} [label=\"", block.label());

    if (function.entry() == &block) {
        text += dot_line(std::format("{}:", function.signature()));
    } else {
        text += dot_line(std::format("{}:", block.label()));
    }

    for (const auto& instruction : block.instructions()) {
        text += dot_line(std::format(" {}", instruction));
    }

    text += dot_line("");
    text += dot_line(std::format("IN:  {{ {}}}", operands_text(liveness.in().at(&block))));
    text += dot_line(std::format("OUT: {{ {}}}", operands_text(liveness.out().at(&block))));
    text += "\"];\n";

    if (block.next()) {
        text += std::format("\t{} -> {} [label=\"Next\"];\n", block.label(), block.next()->label());
    }

    if (block.branch()) {
        text += std::format("\t{} -> {} [label=\"Branch\"];\n", block.label(), block.branch()->label());
    }

    return text;
}

std::string il::to_string(const CFGView& view) {
    std::string text = "digraph CFG {\n";

    text += "\tgraph [fontname = \"Monospace\"];\n";
    text += "\tnode  [fontname = \"Monospace\", shape=box, style=filled, margin=0.1];\n";
    text += "\tedge  [fontname = \"Monospace\"];\n";

    text += "\tbgcolor = \"#f7f7f7\";\n";
    text += "\tsplines = false;\n\n";

    for (auto& function : view.module()) {
        DataflowAnalysis<BlockLivenessAnalysis> liveness;
        liveness.run(function);

        for (auto& block : function) {
            text += block_text(function, block, liveness);
        }
    }

    return text + "}\n";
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
