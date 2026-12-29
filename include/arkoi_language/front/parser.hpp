#pragma once

#include <functional>
#include <optional>
#include <stack>
#include <utility>
#include <vector>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/front/token.hpp"
#include "arkoi_language/utils/diagnostics.hpp"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

namespace arkoi::front {
/**
 * @brief Parses the tokens of a source into the Abstract Syntax Tree (AST).
 *
 * It's a recursive descent parser, where each rule of the grammar has its own function. A function throws a
 * `utils::Error` if the syntax is invalid. The error is caught and reported at the next place where the parser can
 * continue.
 *
 * Every function and every block gets its own scope, which is empty until the `sem::NameResolver` fills it.
 */
class Parser final {
public:
    /**
     * @brief Constructs a `Parser` and removes all comments from the tokens.
     *
     * @param source The source that the tokens belong to.
     * @param tokens The tokens of the `Scanner`, which must end with an `EndOfFile`.
     * @param diagnostics The sink that receives all syntax errors.
     */
    Parser(const std::shared_ptr<pretty_diagnostics::Source>& source,
           std::vector<Token>&& tokens,
           pretty_diagnostics::DiagnosticSink& diagnostics);

    /**
     * @brief Parses all tokens into a program.
     *
     * After a syntax error, the parser continues with the next function. The result is therefore incomplete if the sink
     * has received an error.
     *
     * @return The program with all functions that could be parsed.
     */
    [[nodiscard]] ast::Program parse_program();

private:
    /**
     * @brief Parses a statement outside of a function, which can only be a function definition or a declaration with
     * `extern`.
     *
     * @return The parsed function.
     * @throws utils::Error<reports::UnexpectedToken> If the statement doesn't start with `fun` or `extern`.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_program_statement();

    /** @brief Skips all tokens up to the next `fun`, `extern` or the end of the file. */
    void _recover_program();

    /**
     * @brief Parses a function definition after its `fun`.
     *
     * @param keyword The `fun` that starts the function.
     * @return The parsed function.
     */
    [[nodiscard]] std::unique_ptr<ast::Function> _parse_function(const Token& keyword);

    /**
     * @brief Parses the declaration of a function after its `extern`, which has a calling convention and no block.
     *
     * @param keyword The `extern` that starts the declaration.
     * @return The parsed declaration.
     * @throws utils::Error<reports::UnexpectedToken> If the `fun` or the calling convention is missing, or if the line
     *         doesn't end after the return type.
     */
    [[nodiscard]] std::unique_ptr<ast::ExternFunction> _parse_extern_function(const Token& keyword);

    /**
     * @brief Parses the name, the parameters and the return type of a function.
     *
     * @param table The scope of the function, in which the parameters are declared.
     * @return The parsed signature.
     */
    [[nodiscard]] ast::Signature _parse_signature(std::shared_ptr<sem::SymbolTable> table);

    /**
     * @brief Parses the calling convention of a function between brackets (e.g. `[c]`), if there is one.
     *
     * @return The calling convention with the span of its name, or std::nullopt if there are no brackets.
     * @throws utils::Error<reports::UnexpectedToken> If the name or the closing bracket is missing, or if there is no
     *         calling convention with this name.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Spanned<sem::CallingConvention>> _parse_convention();

    /**
     * @brief Parses the parameters of a function, including the parentheses.
     *
     * An invalid parameter is reported and left out.
     *
     * @return The parsed parameters, which can be empty.
     * @throws utils::SourceError If the file ends before the next parameter can be parsed.
     */
    [[nodiscard]] std::vector<ast::Parameter> _parse_parameters();

    /** @brief Skips all tokens up to the next comma, closing parenthesis or the end of the file. */
    void _recover_parameters();

    /**
     * @brief Parses the name and the type of a parameter.
     *
     * @return The parsed parameter.
     */
    [[nodiscard]] ast::Parameter _parse_parameter();

    /**
     * @brief Parses a type with its leading `@` (e.g. `@u32`).
     *
     * @return The type with the span that includes the `@`.
     * @throws utils::Error<reports::UnexpectedToken> If the `@` or the name of a type is missing.
     */
    [[nodiscard]] pretty_diagnostics::Spanned<sem::Type> _parse_type();

    /**
     * @brief Parses an indented block in a new scope.
     *
     * An invalid statement is reported and left out.
     *
     * @return The parsed block.
     * @throws utils::Error<reports::UnexpectedToken> If the block isn't indented.
     */
    [[nodiscard]] std::unique_ptr<ast::Block> _parse_block();

    /**
     * @brief Parses a return, if, while, variable, assignment or call, including the end of its line.
     *
     * @return The parsed statement.
     * @throws utils::Error<reports::UnexpectedToken> If the tokens don't start any of these statements.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_block_statement();

    /** @brief Skips all tokens up to the next `return`, the end of the block or the end of the file. */
    void _recover_block();

    /**
     * @brief Parses a return statement after its `return`.
     *
     * @param keyword The `return` that starts the statement.
     * @return The parsed return statement.
     */
    [[nodiscard]] std::unique_ptr<ast::Return> _parse_return(const Token& keyword);

    /**
     * @brief Parses an if statement after its `if`, including all of its `else` branches.
     *
     * A branch is either an indented block or a single statement on the same line.
     *
     * @param keyword The `if` that starts the statement.
     * @return The parsed if statement, where an `else if` is another if statement in the `else` branch.
     */
    [[nodiscard]] std::unique_ptr<ast::If> _parse_if(const Token& keyword);

    /**
     * @brief Parses a while statement after its `while`.
     *
     * The body is either an indented block or a single statement on the same line.
     *
     * @param keyword The `while` that starts the statement.
     * @return The parsed while statement.
     */
    [[nodiscard]] std::unique_ptr<ast::While> _parse_while(const Token& keyword);

    /**
     * @brief Parses an assignment after its name.
     *
     * @param name The name of the variable that gets a new value.
     * @return The parsed assignment.
     */
    [[nodiscard]] std::unique_ptr<ast::Assign> _parse_assign(const Token& name);

    /**
     * @brief Parses the declaration of a variable after its first token.
     *
     * @param first The `mut` of a variable that can be changed, or the name of one that can't.
     * @return The parsed variable, which always has an initial value.
     */
    [[nodiscard]] std::unique_ptr<ast::Variable> _parse_variable(const Token& first);

    /**
     * @brief Parses the type of a variable, which can also be `@auto`.
     *
     * @return The type with the span that includes the `@`.
     * @throws utils::Error<reports::UnexpectedToken> If the name of a type is missing.
     */
    [[nodiscard]] pretty_diagnostics::Spanned<ast::VariableType> _parse_variable_type();

    /**
     * @brief Parses a function call after its name, either as a statement or as part of an expression.
     *
     * @param name The name of the called function.
     * @return The parsed call.
     */
    [[nodiscard]] std::unique_ptr<ast::Call> _parse_call(const Token& name);

    /**
     * @brief Parses an expression.
     *
     * Every level of precedence has its own function, which first calls the one that binds tighter. The order is:
     * logical or, logical and, equality, relation, term, factor, unary and primary.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_expression();

    /**
     * @brief Parses a chain of `or`, the operator that binds the weakest.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_logical_or();

    /**
     * @brief Parses a chain of `and`.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_logical_and();

    /**
     * @brief Parses `not`, which binds weaker than a comparison, so `not a == b` is `not (a == b)`.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_logical_not();

    /**
     * @brief Parses a chain of `==` and `!=`.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_equality();

    /**
     * @brief Parses a chain of `<`, `>`, `<=` and `>=`.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_relation();

    /**
     * @brief Parses a chain of `+`, `-`, `+%` and `-%`.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_term();

    /**
     * @brief Parses a chain of `*`, `*%` and `/`.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_factor();

    /**
     * @brief Parses any number of leading `+` and `-` with their operand.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_unary();

    /**
     * @brief Parses a conversion, literal, variable, call or an expression in parentheses.
     *
     * @return The parsed expression.
     * @throws utils::Error<reports::UnexpectedToken> If the token doesn't start an expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_primary();

    /**
     * @brief Parses a conversion, which is a type followed by the value in parentheses (e.g. `@u8(value)`).
     *
     * @return The parsed conversion.
     */
    [[nodiscard]] std::unique_ptr<ast::Cast> _parse_cast();

    /**
     * @brief Parses a numeric, boolean or text literal.
     *
     * @param kind The kind of the literal, which the current token decides.
     * @return The parsed literal.
     */
    [[nodiscard]] std::unique_ptr<ast::Immediate> _parse_immediate(ast::Immediate::Kind kind);

    /**
     * @brief Parses a variable, or a call if the name is followed by parentheses.
     *
     * @return The parsed variable or call.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_identifier();

    /**
     * @brief Parses an expression in parentheses, which only groups it.
     *
     * @return The parsed expression.
     */
    [[nodiscard]] std::unique_ptr<ast::Node> _parse_group();

    /**
     * @brief Returns the innermost scope.
     *
     * There must be at least one scope, thus `_enter_scope()` has to be called first.
     *
     * @return The symbol table of the scope.
     */
    [[nodiscard]] std::shared_ptr<sem::SymbolTable> _current_scope();

    /**
     * @brief Enters a new scope inside of the current one, or the root scope if there is none yet.
     *
     * @return The symbol table of the new scope.
     */
    std::shared_ptr<sem::SymbolTable> _enter_scope();

    /**
     * @brief Leaves the current scope and returns to the one around it.
     *
     * @throws utils::InternalError If there is no scope to leave.
     */
    void _exit_scope();

    /**
     * @brief Returns the current token without consuming it.
     *
     * @return The current token.
     */
    [[nodiscard]] const Token& _current();

    /**
     * @brief Returns the token after the current one without consuming anything.
     *
     * @return The next token, or the end of the file if the current token is the end already.
     */
    [[nodiscard]] const Token& _peek();

    /** @brief Skips the current token, unless it's the end of the file. */
    void _next();

    /**
     * @brief Consumes the current token, whatever its type is.
     *
     * @return The consumed token.
     */
    const Token& _consume_any();

    /**
     * @brief Consumes the current token, which must have the given type.
     *
     * A token of another type is kept, so the parser can continue with it after the error.
     *
     * @param type The required type.
     * @return The consumed token.
     * @throws utils::Error<reports::UnexpectedToken> If the token has another type.
     */
    const Token& _consume(Token::Type type);

    /**
     * @brief Consumes the current token if it fulfills a predicate.
     *
     * @param predicate Decides whether the token gets consumed.
     * @return The consumed token, or std::nullopt if the predicate rejects it.
     */
    [[nodiscard]] std::optional<Token> _try_consume(const std::function<bool(const Token&)>& predicate);

    /**
     * @brief Consumes the current token if it has the given type.
     *
     * @param type The type to look for.
     * @return The consumed token, or std::nullopt if it has another type.
     */
    std::optional<Token> _try_consume(Token::Type type);

    /**
     * @brief Converts a token to its arithmetic or comparison operator.
     *
     * @param token The token, which must be one of these operators. `&&` and `||` aren't supported.
     * @return The binary operator.
     */
    [[nodiscard]] static ast::Binary::Operator _to_binary_operator(const Token& token);

    /**
     * @brief Converts a token to its unary operator.
     *
     * @param token The token, which must be a `+` or `-`.
     * @return The unary operator.
     */
    [[nodiscard]] static ast::Unary::Operator _to_unary_operator(const Token& token);

    /**
     * @brief Checks if a token is a `*` or `/`.
     *
     * @param token The token to check.
     * @return True if it's one of these operators.
     */
    [[nodiscard]] static bool _is_factor_operator(const Token& token);

    /**
     * @brief Checks if a token is a `==` or `!=`.
     *
     * @param token The token to check.
     * @return True if it's one of these operators.
     */
    [[nodiscard]] static bool _is_equality_operator(const Token& token);

    /**
     * @brief Checks if a token is a `<`, `>`, `<=` or `>=`.
     *
     * @param token The token to check.
     * @return True if it's one of these operators.
     */
    [[nodiscard]] static bool _is_relational_operator(const Token& token);

    /**
     * @brief Checks if a token is a binary `+` or `-`.
     *
     * @param token The token to check.
     * @return True if it's one of these operators.
     */
    [[nodiscard]] static bool _is_term_operator(const Token& token);

    /**
     * @brief Checks if a token is a unary `+` or `-`.
     *
     * @param token The token to check.
     * @return True if it's one of these operators.
     */
    [[nodiscard]] static bool _is_unary_operator(const Token& token);

private:
    std::shared_ptr<pretty_diagnostics::Source> _source;
    pretty_diagnostics::DiagnosticSink& _diagnostics;

    std::stack<std::shared_ptr<sem::SymbolTable>> _scopes;
    std::vector<Token> _tokens;
    size_t _position{ };
};

} // namespace arkoi::front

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
