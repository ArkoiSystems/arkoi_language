#pragma once

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/sem/type.hpp"
#include "arkoi_language/utils/diagnostics.hpp"

namespace arkoi::sem {
/**
 * @brief Determines the type of every expression in the AST.
 *
 * Where a type differs from the one that is needed, the expression is wrapped in an `ast::Cast`. Numeric literals take
 * the type of their context, which is passed down as a hint (e.g. the type of the variable that they are assigned to).
 *
 * The names must already be resolved by the `NameResolver`.
 */
class TypeResolver final : ast::Visitor {
public:
    /**
     * @brief Constructs a `TypeResolver`.
     *
     * @param program The program whose types are resolved.
     * @param diagnostics The sink that receives all errors.
     */
    TypeResolver(ast::Program& program, pretty_diagnostics::DiagnosticSink& diagnostics) :
        _diagnostics(diagnostics),
        _program(program) { }

    /** @brief Resolves the types of all expressions in the program. */
    void resolve();

private:
    /** @brief Chooses the type of an operation from the types of its operands, or std::nullopt if there is none. */
    using CommonType = std::optional<Type> (*)(const Type& left, const Type& right);

    /**
     * @brief Resolves the signatures of all functions before their blocks, as they can be called before their
     * definition.
     */
    void visit(ast::Program& node) override;

    /**
     * @brief Sets the types of the parameters and the return type in the symbols of a function.
     *
     * @param signature The name, the parameters and the return type of the function.
     */
    void _resolve_signature(ast::Signature& signature);

    /**
     * @brief Reports a calling convention, parameters and a return type that the function that starts the program
     * can't have.
     *
     * @param node The function that starts the program.
     */
    void _check_main(const ast::Function& node);

    /**
     * @brief Reports the declaration of the function that starts the program with `extern`, as it has no block.
     *
     * @param node The declaration of the function that starts the program.
     */
    void _check_main(const ast::ExternFunction& node);

    /** @brief Resolves the block of the function, where the signature is already resolved. */
    void visit(ast::Function& node) override;

    /** @brief Does nothing, as the signature is already resolved and there is no block. */
    void visit([[maybe_unused]] ast::ExternFunction& node) override { }

    /** @brief Resolves all statements. */
    void visit(ast::Block& node) override;

    /** @brief Sets the type in the symbol of the parameter. */
    void visit(ast::Parameter& node) override;

    /** @brief Resolves a numeric or a boolean literal. */
    void visit(ast::Immediate& node) override;

    /**
     * @brief Chooses the type of a numeric literal, which is the hint if it's an arithmetic type and the default type
     * otherwise.
     *
     * An error is reported if the type can't represent the literal.
     *
     * @param node The literal to resolve.
     */
    void _visit_numeric(ast::Immediate& node);

    /**
     * @brief Sets the type of a boolean literal, which is always `bool`.
     *
     * @param node The literal to resolve.
     */
    void _visit_boolean(ast::Immediate& node);

    /**
     * @brief Sets the type of a text literal, which is always `*u8`, the type of a text for the functions of C.
     *
     * @param node The literal to resolve.
     */
    void _visit_text(ast::Immediate& node);

    /**
     * @brief Sets the type in the symbol of the variable and casts the initial value to it.
     *
     * With `@auto`, the variable takes the type of its initial value instead.
     */
    void visit(ast::Variable& node) override;

    /** @brief Casts the returned expression to the return type of the function. */
    void visit(ast::Return& node) override;

    /** @brief Takes the type of the variable, or the return type of the function. */
    void visit(ast::Identifier& node) override;

    /** @brief Resolves a binary operation, depending on whether its operator is arithmetic, a comparison or logical. */
    void visit(ast::Binary& node) override;

    /**
     * @brief Converts both operands of `and` or `or` to `bool`, which is also the type of the result.
     *
     * @param node The operation to resolve.
     */
    void _visit_logical(ast::Binary& node);

    /**
     * @brief Converts both operands of a comparison to a type that can represent every value of both, while the result
     * is a `bool`.
     *
     * @param node The operation to resolve.
     */
    void _visit_comparison(ast::Binary& node);

    /**
     * @brief Converts both operands of an arithmetic operation to their common type, which is also the type of the
     * result.
     *
     * @param node The operation to resolve.
     */
    void _visit_arithmetic(ast::Binary& node);

    /**
     * @brief Takes the type of the operand, or `s32` for a boolean like in a calculation, which is also the type of the
     * result.
     */
    void visit(ast::Unary& node) override;

    /** @brief Resolves the expression and takes the type that it's converted to. */
    void visit(ast::Cast& node) override;

    /** @brief Casts the new value to the type of the variable. */
    void visit(ast::Assign& node) override;

    /** @brief Casts the arguments to the types of the parameters, or reports an error if their count is wrong. */
    void visit(ast::Call& node) override;

    /** @brief Casts the condition to `bool` and resolves all branches. */
    void visit(ast::If& node) override;

    /** @brief Casts the condition to `bool` and resolves the body. */
    void visit(ast::While& node) override;

    /**
     * @brief Resolves an expression and returns its type.
     *
     * @param operand The expression to resolve.
     * @param hint The type that the context expects, or std::nullopt if there is none. The result can still be another
     * type.
     * @return The type of the expression.
     * @throws utils::InternalError If the node has no type.
     */
    Type _resolve_type(ast::Node& operand, const std::optional<Type>& hint);

    /**
     * @brief Resolves an expression that has to be a boolean, such as a condition or an operand of `and`, `or` and
     * `not`, and converts it to a boolean if it has another type.
     *
     * @param node The expression to resolve, which is replaced by its conversion if it isn't a boolean.
     */
    void _resolve_boolean(std::unique_ptr<ast::Node>& node);

    /**
     * @brief Resolves the types of both operands of an operation.
     *
     * A literal takes the type of the other operand, such as the `5` in `5 + x`, so that operand is resolved first.
     *
     * @param node The operation whose operands are resolved.
     * @param hint The type that the context expects of the operands, or std::nullopt if there is none.
     * @return The types of the left and the right operand.
     */
    std::pair<Type, Type> _resolve_operand_types(ast::Binary& node, const std::optional<Type>& hint);

    /**
     * @brief Resolves both operands of a comparison or an arithmetic operation, and converts them to a common type.
     *
     * @param node The operation whose operands are resolved, which are replaced by their conversions.
     * @param hint The type that the context expects of the operands, or std::nullopt if there is none.
     * @param choose_type Chooses the common type of the operands, or std::nullopt if they have none.
     * @return The common type, or std::nullopt if an operand can't be used with operators or there is no common type,
     * which are reported.
     */
    std::optional<Type> _resolve_operands(ast::Binary& node, const std::optional<Type>& hint, CommonType choose_type);

    /**
     * @brief Checks that a type is converted to another one by itself, and reports an error otherwise.
     *
     * @param from The type to convert.
     * @param to The type to convert to.
     * @param span Where the value of the type is, which is shown in the error.
     * @return True if there is a conversion.
     */
    bool _check_conversion(const Type& from, const Type& to, const pretty_diagnostics::Span& span);

    /**
     * @brief Wraps an expression in an `ast::Cast`, or reports an error if its type can't be converted.
     *
     * @param node The expression to wrap, which is moved into the cast.
     * @param from The type of the expression.
     * @param to The type to convert to.
     * @return The cast, or the expression itself if there is no conversion.
     */
    std::unique_ptr<ast::Node> _cast(std::unique_ptr<ast::Node>& node, const Type& from, const Type& to);

    /**
     * @brief Checks that operators can be used on the type of an operand, which are numbers and booleans, and reports
     * an error otherwise.
     *
     * @param type The type of the operand.
     * @param span Where the operand is, which is shown in the error.
     * @return True if operators can be used on the type.
     */
    bool _check_operand(const Type& type, const pretty_diagnostics::Span& span);

    /**
     * @brief Returns the type of an operation that is kept after an error, so the rest of the program is still checked.
     *
     * @return The expected type, which avoids errors that only follow from the first one, or s32 if there is none.
     */
    [[nodiscard]] Type _placeholder_type() const;

    /**
     * @brief Checks if the type of an expression depends on its context.
     *
     * This applies to numeric literals, and to arithmetic operations that only consist of them. Everything else
     * determines its own type.
     *
     * @param node The expression to check.
     * @return True if the expression needs a hint.
     */
    static bool _requires_type_hint(ast::Node& node);

private:
    pretty_diagnostics::DiagnosticSink& _diagnostics;
    ast::Program& _program;

    std::optional<Type> _current_type;
    std::optional<Type> _return_type;
    std::optional<Type> _hint_type;
};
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
