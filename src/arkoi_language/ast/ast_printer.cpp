#include "arkoi_language/ast/ast_printer.hpp"

#include <print>

#include "arkoi_language/ast/nodes.hpp"

using namespace arkoi::ast;

static constexpr std::string NON_LAST_CHILD_PREFIX = "├─ ";
static constexpr std::string LAST_CHILD_PREFIX = "└─ ";
static constexpr std::string NON_LAST_INDENTATION = "│  ";
static constexpr std::string LAST_INDENTATION = "   ";

std::stringstream ASTPrinter::print(Program& program) {
    std::stringstream output;
    ASTPrinter printer(output);
    printer.visit(program);
    return output;
}

void ASTPrinter::print_child(const std::function<void()>& callback, const bool is_last) {
    std::print(_output, "{}{}", _indentation, is_last ? LAST_CHILD_PREFIX : NON_LAST_CHILD_PREFIX);

    const auto indent_before = _indentation;
    _indentation += (is_last ? LAST_INDENTATION : NON_LAST_INDENTATION);

    callback();

    _indentation = indent_before;
}

void ASTPrinter::visit(Program& node) {
    std::println(_output, "Program");

    print_child(
        [&] {
            std::println(_output, "Statements");

            for (size_t index = 0; index < node.statements().size(); index++) {
                const bool is_last = (index == node.statements().size() - 1);

                const auto& statement = node.statements()[index];
                print_child([&] { statement->accept(*this); }, is_last);
            }
        },
        true);
}

void ASTPrinter::visit(Function& node) {
    std::println(_output, "Function");

    print_child([&] { node.name().accept(*this); }, false);

    print_child(
        [&] {
            std::println(_output, "Parameters");

            for (size_t index = 0; index < node.parameters().size(); index++) {
                const bool is_last = (index == node.parameters().size() - 1);

                auto& parameter = node.parameters()[index];
                print_child([&] { parameter.accept(*this); }, is_last);
            }
        },
        false);

    print_child([&] { node.block()->accept(*this); }, true);
}

void ASTPrinter::visit(Block& node) {
    std::println(_output, "Block");

    print_child(
        [&] {
            std::println(_output, "Statements");

            for (size_t index = 0; index < node.statements().size(); index++) {
                const bool is_last = (index == node.statements().size() - 1);

                const auto& statement = node.statements()[index];
                print_child([&] { statement->accept(*this); }, is_last);
            }
        },
        true);
}

void ASTPrinter::visit(Parameter& node) {
    std::println(_output, "Parameter");

    print_child([&] { node.name().accept(*this); }, true);
}

void ASTPrinter::visit(Immediate& node) {
    std::println(_output, "Immediate[value={}, kind={}]", node.value().span().substr(), node.kind());
}

void ASTPrinter::visit(Variable& node) {
    std::println(_output, "Variable");

    print_child([&] { node.name().accept(*this); }, false);
    print_child([&] { node.expression()->accept(*this); }, true);
}

void ASTPrinter::visit(Return& node) {
    std::println(_output, "Return");

    print_child([&] { node.expression()->accept(*this); }, true);
}

void ASTPrinter::visit(Identifier& node) {
    std::println(_output, "Identifier[value={}, kind={}]", node.value().span().substr(), node.kind());
}

void ASTPrinter::visit(Binary& node) {
    std::println(_output, "Binary[op={}]", node.op());

    print_child([&] { node.left()->accept(*this); }, false);
    print_child([&] { node.right()->accept(*this); }, true);
}

void ASTPrinter::visit(Unary& node) {
    std::println(_output, "Unary[op={}]", node.op());

    print_child([&] { node.expression()->accept(*this); }, true);
}

void ASTPrinter::visit(Cast& node) {
    std::println(_output, "Cast");

    print_child([&] { node.expression()->accept(*this); }, true);
}

void ASTPrinter::visit(Assign& node) {
    std::println(_output, "Assign");

    print_child([&] { node.name().accept(*this); }, false);
    print_child([&] { node.expression()->accept(*this); }, true);
}

void ASTPrinter::visit(Call& node) {
    std::println(_output, "Call");

    print_child(
        [&] {
            std::println(_output, "Arguments");

            for (size_t index = 0; index < node.arguments().size(); index++) {
                const bool is_last = (index == node.arguments().size() - 1);

                const auto& argument = node.arguments()[index];
                print_child([&] { argument->accept(*this); }, is_last);
            }
        },
        true);
}

void ASTPrinter::visit(If& node) {
    std::println(_output, "If");

    print_child([&] { node.condition()->accept(*this); }, false);
    print_child([&] { node.branch()->accept(*this); }, node.next() == nullptr);

    if (!node.next()) {
        return;
    }

    print_child([&] { node.next()->accept(*this); }, node.next() != nullptr);
}

void ASTPrinter::visit(While& node) {
    std::println(_output, "While");

    print_child([&] { node.condition()->accept(*this); }, false);
    print_child([&] { node.then()->accept(*this); }, true);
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
