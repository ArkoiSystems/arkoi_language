#pragma once

namespace arkoi::ast {
class ExternFunction;
class Identifier;
class Parameter;
class Immediate;
class Variable;
class Function;
class Program;
class Assign;
class Return;
class Binary;
class Unary;
class While;
class Block;
class Cast;
class Call;
class If;

/**
 * @brief The base class of everything that processes the AST.
 *
 * A node calls the `visit()` of its own type from `Node::accept()`. The visitor decides whether and in which order it
 * visits the children of a node.
 */
class Visitor {
public:
    virtual ~Visitor() = default;

    /** @brief Visits the root of the AST. */
    virtual void visit(Program& node) = 0;

    /** @brief Visits the definition of a function. */
    virtual void visit(Function& node) = 0;

    /** @brief Visits the declaration of a function with `extern`. */
    virtual void visit(ExternFunction& node) = 0;

    /** @brief Visits a block. */
    virtual void visit(Block& node) = 0;

    /** @brief Visits a parameter of a function. */
    virtual void visit(Parameter& node) = 0;

    /** @brief Visits a literal. */
    virtual void visit(Immediate& node) = 0;

    /** @brief Visits the declaration of a variable. */
    virtual void visit(Variable& node) = 0;

    /** @brief Visits a return statement. */
    virtual void visit(Return& node) = 0;

    /** @brief Visits the name of a function or a variable. */
    virtual void visit(Identifier& node) = 0;

    /** @brief Visits an operation with two operands. */
    virtual void visit(Binary& node) = 0;

    /** @brief Visits an operation with a single operand. */
    virtual void visit(Unary& node) = 0;

    /** @brief Visits a conversion to another type. */
    virtual void visit(Cast& node) = 0;

    /** @brief Visits an assignment. */
    virtual void visit(Assign& node) = 0;

    /** @brief Visits a function call. */
    virtual void visit(Call& node) = 0;

    /** @brief Visits an if statement. */
    virtual void visit(If& node) = 0;

    /** @brief Visits a while statement. */
    virtual void visit(While& node) = 0;
};

/**
 * @brief Turns a set of lambdas into a `Visitor`, where the type of the node decides which of them is called.
 *
 * It's used by `Node::visit()`, so a single decision on the type of a node doesn't need a visitor class of its own.
 *
 * @tparam Callback The lambdas, usually combined with `match`, which need one for each type of node.
 */
template <typename Callback>
class CallbackVisitor final : public Visitor {
public:
    /**
     * @brief Constructs a `CallbackVisitor`.
     *
     * @param callback The lambdas to call.
     */
    explicit CallbackVisitor(const Callback& callback) :
        _callback(callback) { }

    /** @brief Calls the lambda that takes a program. */
    void visit(Program& node) override { _callback(node); }

    /** @brief Calls the lambda that takes the definition of a function. */
    void visit(Function& node) override { _callback(node); }

    /** @brief Calls the lambda that takes the declaration of a function with `extern`. */
    void visit(ExternFunction& node) override { _callback(node); }

    /** @brief Calls the lambda that takes a block. */
    void visit(Block& node) override { _callback(node); }

    /** @brief Calls the lambda that takes a parameter. */
    void visit(Parameter& node) override { _callback(node); }

    /** @brief Calls the lambda that takes a literal. */
    void visit(Immediate& node) override { _callback(node); }

    /** @brief Calls the lambda that takes the declaration of a variable. */
    void visit(Variable& node) override { _callback(node); }

    /** @brief Calls the lambda that takes a return statement. */
    void visit(Return& node) override { _callback(node); }

    /** @brief Calls the lambda that takes a name. */
    void visit(Identifier& node) override { _callback(node); }

    /** @brief Calls the lambda that takes an operation with two operands. */
    void visit(Binary& node) override { _callback(node); }

    /** @brief Calls the lambda that takes an operation with a single operand. */
    void visit(Unary& node) override { _callback(node); }

    /** @brief Calls the lambda that takes a conversion. */
    void visit(Cast& node) override { _callback(node); }

    /** @brief Calls the lambda that takes an assignment. */
    void visit(Assign& node) override { _callback(node); }

    /** @brief Calls the lambda that takes a function call. */
    void visit(Call& node) override { _callback(node); }

    /** @brief Calls the lambda that takes an if statement. */
    void visit(If& node) override { _callback(node); }

    /** @brief Calls the lambda that takes a while statement. */
    void visit(While& node) override { _callback(node); }

private:
    const Callback& _callback;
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
