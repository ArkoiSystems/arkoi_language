#pragma once

#include <stack>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/front/token.hpp"
#include "arkoi_language/sem/symbol_table.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/reports.hpp"

namespace arkoi::sem {
/**
 * @brief Connects every name in the AST with the symbol that it refers to.
 *
 * An error is reported if a name is defined twice in the same scope, or if it isn't defined in any accessible scope.
 */
class NameResolver final : ast::Visitor {
public:
    /**
     * @brief Constructs a `NameResolver`.
     *
     * @param program The program whose names are resolved.
     * @param diagnostics The sink that receives all errors.
     */
    NameResolver(ast::Program& program, pretty_diagnostics::DiagnosticSink& diagnostics) :
        _diagnostics(diagnostics),
        _program(program) { }

    /** @brief Resolves all names of the program. */
    void resolve();

private:
    /** @brief Declares all functions before resolving them, so they can be called before their definition. */
    void visit(ast::Program& node) override;

    /**
     * @brief Declares a function without resolving its parameters.
     *
     * @param signature The name, the parameters and the return type of the function.
     * @param convention The calling convention of the function, which decides whether its name is reserved.
     */
    void _declare(ast::Signature& signature, CallingConvention convention);

    /** @brief Declares the parameters in the scope of the function, then resolves its block. */
    void visit(ast::Function& node) override;

    /** @brief Declares the parameters in the scope of the function, which has no block. */
    void visit(ast::ExternFunction& node) override;

    /**
     * @brief Declares the parameters in the current scope and adds them to the symbol of the function.
     *
     * @param signature The name, the parameters and the return type of the function.
     */
    void _resolve_parameters(ast::Signature& signature);

    /** @brief Resolves the statements in the scope of the block. */
    void visit(ast::Block& node) override;

    /** @brief Declares the parameter in the current scope. */
    void visit(ast::Parameter& node) override;

    /** @brief Connects the name with its symbol, or reports an error if there is none. */
    void visit(ast::Identifier& node) override;

    /** @brief Does nothing, as a literal doesn't contain any names. */
    void visit([[maybe_unused]] ast::Immediate& node) override { }

    /** @brief Resolves the initial value, then declares the variable in the current scope. */
    void visit(ast::Variable& node) override;

    /** @brief Resolves the returned expression. */
    void visit(ast::Return& node) override;

    /** @brief Resolves both operands. */
    void visit(ast::Binary& node) override;

    /** @brief Resolves the operand. */
    void visit(ast::Unary& node) override;

    /** @brief Resolves the expression that gets converted. */
    void visit(ast::Cast& node) override;

    /** @brief Resolves the variable and its new value. */
    void visit(ast::Assign& node) override;

    /** @brief Resolves the function and the arguments. */
    void visit(ast::Call& node) override;

    /** @brief Resolves the condition and all branches. */
    void visit(ast::If& node) override;

    /** @brief Resolves the condition and the body. */
    void visit(ast::While& node) override;

    /**
     * @brief Adds a new symbol to the current scope, or reports an error if its name is already taken there.
     *
     * @tparam Type The kind of the symbol.
     * @tparam Args The types of the additional arguments.
     * @param token The name of the symbol.
     * @param args The additional arguments for the constructor of the symbol.
     */
    template <typename Type, typename... Args>
    void _check_non_existence(const front::Token& token, Args&&... args);

    /**
     * @brief Searches a symbol in all accessible scopes, and reports an error if there is none.
     *
     * @tparam Type The kind of the symbol.
     * @param token The name of the symbol.
     * @return The symbol, or nullptr if it doesn't exist.
     */
    template <typename Type>
    [[nodiscard]] std::shared_ptr<Symbol> _check_existence(const front::Token& token);

private:
    std::stack<std::shared_ptr<SymbolTable>> _scopes;
    pretty_diagnostics::DiagnosticSink& _diagnostics;
    ast::Program& _program;
};

#include "arkoi_language/sem/name_resolver.tpp"
} // namespace arkoi::sem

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
