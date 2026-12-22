#pragma once

#include <functional>
#include <sstream>
#include <string>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/ast/visitor.hpp"

namespace arkoi::ast {
/** @brief Prints the AST as a tree, where lines connect the nodes with their children. */
class ASTPrinter final : public Visitor {
public:
    /**
     * @brief Constructs an `ASTPrinter`.
     *
     * @param output The stream to print to.
     */
    explicit ASTPrinter(std::stringstream& output) :
        _output(output) { }

public:
    /**
     * @brief Prints a whole program.
     *
     * @param program The program to print.
     * @return The stream with the printed tree.
     */
    [[nodiscard]] static std::stringstream print(Program& program);

    /**
     * @brief Prints a child one level deeper than the current node.
     *
     * @param callback Prints the child, usually by calling its `accept()`.
     * @param is_last True if no other child of the same parent follows, so the line to the next one is left out.
     */
    void print_child(const std::function<void()>& callback, bool is_last);

    /** @brief Prints all functions of the program. */
    void visit(Program& node) override;

    /** @brief Prints the name, the parameters and the block, but not the return type. */
    void visit(Function& node) override;

    /** @brief Prints all statements of the block. */
    void visit(Block& node) override;

    /** @brief Prints the name, but not the type. */
    void visit(Parameter& node) override;

    /** @brief Prints the text and the kind of the literal. */
    void visit(Immediate& node) override;

    /** @brief Prints the name and the initial value, but not the type. */
    void visit(Variable& node) override;

    /** @brief Prints the returned value. */
    void visit(Return& node) override;

    /** @brief Prints the name and what it belongs to. */
    void visit(Identifier& node) override;

    /** @brief Prints the operator and both operands. */
    void visit(Binary& node) override;

    /** @brief Prints the operator and the operand. */
    void visit(Unary& node) override;

    /** @brief Prints the value that is converted, but not the types. */
    void visit(Cast& node) override;

    /** @brief Prints the name of the variable and its new value. */
    void visit(Assign& node) override;

    /** @brief Prints the arguments, but not the name of the function. */
    void visit(Call& node) override;

    /** @brief Prints the condition and the branches. */
    void visit(If& node) override;

    /** @brief Prints the condition and the body. */
    void visit(While& node) override;

    /** @brief Returns the stream that is printed to. */
    [[nodiscard]] auto& output(this auto& self) { return self._output; }

private:
    std::stringstream& _output;
    std::string _indentation;
};
} // namespace arkoi::ast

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
