#include "arkoi_language/ast/tree_view.hpp"

#include <format>
#include <memory>
#include <string_view>
#include <vector>

using namespace arkoi::ast;
using namespace arkoi;

static constexpr std::string NON_LAST_CHILD_PREFIX = "├─ ";
static constexpr std::string LAST_CHILD_PREFIX = "└─ ";
static constexpr std::string NON_LAST_INDENTATION = "│  ";
static constexpr std::string LAST_INDENTATION = "   ";

static void add_node(std::string& text, Node& node, const std::string& indentation);

static Node& node_of(const std::unique_ptr<Node>& child) {
    return *child;
}

static Node& node_of(Parameter& child) {
    return child;
}

static void add_child(std::string& text, Node& child, const std::string& indentation, const bool is_last) {
    text += indentation + (is_last ? LAST_CHILD_PREFIX : NON_LAST_CHILD_PREFIX);
    add_node(text, child, indentation + (is_last ? LAST_INDENTATION : NON_LAST_INDENTATION));
}

template <typename Child>
static void add_group(std::string& text,
                      const std::string_view name,
                      std::vector<Child>& children,
                      const std::string& indentation,
                      const bool is_last) {
    text += std::format("{}{}{}\n", indentation, is_last ? LAST_CHILD_PREFIX : NON_LAST_CHILD_PREFIX, name);

    const auto group_indentation = indentation + (is_last ? LAST_INDENTATION : NON_LAST_INDENTATION);
    for (size_t index = 0; index < children.size(); index++) {
        add_child(text, node_of(children[index]), group_indentation, index == children.size() - 1);
    }
}

static void add_node(std::string& text, Node& node, const std::string& indentation) {
    node.visit(match{
        [&](Program& program) {
            text += "Program\n";
            add_group(text, "Statements", program.statements(), indentation, true);
        },
        [&](Function& function) {
            text += "Function\n";
            add_child(text, function.signature().name(), indentation, false);
            add_group(text, "Parameters", function.signature().parameters(), indentation, false);
            add_child(text, *function.block(), indentation, true);
        },
        [&](ExternFunction& function) {
            text += "ExternFunction\n";
            add_child(text, function.signature().name(), indentation, false);
            add_group(text, "Parameters", function.signature().parameters(), indentation, true);
        },
        [&](Block& block) {
            text += "Block\n";
            add_group(text, "Statements", block.statements(), indentation, true);
        },
        [&](Parameter& parameter) {
            text += "Parameter\n";
            add_child(text, parameter.name(), indentation, true);
        },
        [&](const Immediate& immediate) {
            text += std::format("Immediate[value={}, kind={}]\n", immediate.value().span().substr(), immediate.kind());
        },
        [&](Variable& variable) {
            text += std::format("Variable[mutable={}]\n", variable.is_mutable());
            add_child(text, variable.name(), indentation, false);
            add_child(text, *variable.expression(), indentation, true);
        },
        [&](const Return& ret) {
            text += "Return\n";
            add_child(text, *ret.expression(), indentation, true);
        },
        [&](const Identifier& identifier) {
            text +=
                std::format("Identifier[value={}, kind={}]\n", identifier.value().span().substr(), identifier.kind());
        },
        [&](const Binary& binary) {
            text += std::format("Binary[op={}]\n", binary.op());
            add_child(text, *binary.left(), indentation, false);
            add_child(text, *binary.right(), indentation, true);
        },
        [&](const Unary& unary) {
            text += std::format("Unary[op={}]\n", unary.op());
            add_child(text, *unary.expression(), indentation, true);
        },
        [&](const Cast& cast) {
            text += "Cast\n";
            add_child(text, *cast.expression(), indentation, true);
        },
        [&](Assign& assign) {
            text += "Assign\n";
            add_child(text, assign.name(), indentation, false);
            add_child(text, *assign.expression(), indentation, true);
        },
        [&](Call& call) {
            text += "Call\n";
            add_group(text, "Arguments", call.arguments(), indentation, true);
        },
        [&](const If& conditional) {
            text += "If\n";
            add_child(text, *conditional.condition(), indentation, false);
            add_child(text, *conditional.branch(), indentation, !conditional.next());

            if (conditional.next()) {
                add_child(text, *conditional.next(), indentation, true);
            }
        },
        [&](const While& loop) {
            text += "While\n";
            add_child(text, *loop.condition(), indentation, false);
            add_child(text, *loop.then(), indentation, true);
        },
    });
}

std::string ast::to_string(const TreeView& view) {
    std::string text;
    add_node(text, view.program(), "");
    return text;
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
