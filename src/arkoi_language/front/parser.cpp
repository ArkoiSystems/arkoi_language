#include "arkoi_language/front/parser.hpp"

#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/sem/symbol_table.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/reports.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace pretty_diagnostics;
using namespace arkoi::front;
using namespace arkoi;


Parser::Parser(const std::shared_ptr<Source>& source, std::vector<Token>&& tokens, DiagnosticSink& diagnostics) :
    _source(source),
    _diagnostics(diagnostics),
    _tokens(std::move(tokens)) {
    for (auto it = _tokens.begin(); it != _tokens.end();) {
        if (it->type() == Token::Type::Comment) {
            it = _tokens.erase(it);

            if (it == _tokens.end() || it->type() != Token::Type::Newline) {
                continue;
            }

            it = _tokens.erase(it);
        } else {
            ++it;
        }
    }
}

ast::Program Parser::parse_program() {
    std::vector<std::unique_ptr<ast::Node>> statements;
    const auto own_scope = _enter_scope();

    while (true) {
        const auto& current = _current();
        if (current.type() == Token::Type::Newline) {
            _next();
            continue;
        }

        if (current.type() == Token::Type::EndOfFile) {
            break;
        }

        try {
            statements.push_back(_parse_program_statement());
        } catch (const utils::Error<reports::UnexpectedEndOfTokens>&) {
            break;
        } catch (const utils::SourceError& error) {
            _diagnostics.report(error.report());
            _recover_program();
        }
    }

    _exit_scope();

    // Catch the case where the statement list is empty and thus can't return a valid span.
    if (statements.empty()) {
        return { std::move(statements), Span(_source, 0, 0), own_scope };
    }

    const auto span = statements.front()->span().join(statements.back()->span());

    return { std::move(statements), span, own_scope };
}

std::unique_ptr<ast::Node> Parser::_parse_program_statement() {
    const auto& current = _consume_any();
    if (current.type() == Token::Type::Fun) {
        return _parse_function(current);
    }

    throw utils::Error(reports::UnexpectedToken{
        .got = current.describe(),
        .expected = {
            .value = Token::describe_expected(Token::Type::Fun),
            .span = current.span(),
        },
    });
}

void Parser::_recover_program() {
    while (true) {
        const auto& current = _current();
        switch (current.type()) {
            case Token::Type::Fun:
            case Token::Type::EndOfFile: return;
            default: _next();
        }
    }
}

std::unique_ptr<ast::Function> Parser::_parse_function(const Token& keyword) {
    const auto own_scope = _enter_scope();

    const auto& name = _consume(Token::Type::Identifier);
    const auto identifier = ast::Identifier(name, ast::Identifier::Kind::Function, name.span());

    auto parameters = _parse_parameters();

    auto [return_type, return_span] = _parse_type();

    _consume(Token::Type::Colon);

    _consume(Token::Type::Newline);

    auto block = _parse_block();

    _exit_scope();

    const auto span = keyword.span().join(block->span());

    return std::make_unique<ast::Function>(identifier,
                                           std::move(parameters),
                                           return_type,
                                           std::move(block),
                                           span,
                                           own_scope);
}

std::vector<ast::Parameter> Parser::_parse_parameters() {
    std::vector<ast::Parameter> parameters;

    _consume(Token::Type::LParent);

    while (true) {
        const auto& current = _current();
        if (current.type() == Token::Type::EndOfFile) {
            throw utils::Error(reports::UnexpectedEndOfTokens{
                .last_token_span = _tokens.back().span(),
            });
        }
        if (current.type() == Token::Type::RParent) {
            break;
        }

        if (!parameters.empty()) {
            _consume(Token::Type::Comma);
        }

        try {
            parameters.push_back(_parse_parameter());
        } catch (const utils::Error<reports::UnexpectedEndOfTokens>&) {
            // Propagate this error and don't try to recover here.
            throw;
        } catch (const utils::SourceError& error) {
            _diagnostics.report(error.report());
            _recover_parameters();
        }
    }

    _consume(Token::Type::RParent);

    return parameters;
}

void Parser::_recover_parameters() {
    while (true) {
        const auto& current = _current();
        switch (current.type()) {
            case Token::Type::Comma:
            case Token::Type::RParent:
            case Token::Type::EndOfFile: return;
            default: _next();
        }
    }
}

ast::Parameter Parser::_parse_parameter() {
    const auto& name = _consume(Token::Type::Identifier);
    const auto identifier = ast::Identifier(name, ast::Identifier::Kind::Variable, name.span());

    auto [type, type_span] = _parse_type();

    const auto span = name.span().join(type_span);

    return { identifier, type, span };
}

std::pair<sem::Type, Span> Parser::_parse_type() {
    const auto& start_token = _consume(Token::Type::At);

    const auto token = _consume_any();

    const auto span = start_token.span().join(token.span());

    switch (token.type()) {
        case Token::Type::U8: return { sem::U8_TYPE, span };
        case Token::Type::S8: return { sem::S8_TYPE, span };
        case Token::Type::U16: return { sem::U16_TYPE, span };
        case Token::Type::S16: return { sem::S16_TYPE, span };
        case Token::Type::U32: return { sem::U32_TYPE, span };
        case Token::Type::S32: return { sem::S32_TYPE, span };
        case Token::Type::U64: return { sem::U64_TYPE, span };
        case Token::Type::S64: return { sem::S64_TYPE, span };
        case Token::Type::USize: return { sem::USIZE_TYPE, span };
        case Token::Type::SSize: return { sem::SSIZE_TYPE, span };
        case Token::Type::F32: return { sem::F32_TYPE, span };
        case Token::Type::F64: return { sem::F64_TYPE, span };
        case Token::Type::Bool: return { sem::BOOL_TYPE, span };
        default:
            throw utils::Error(reports::UnexpectedToken{
            .got = token.describe(),
            .expected = {
                .value = "the name of a type",
                .span = token.span(),
            },
            .explanation = "The types are u8, s8, u16, s16, u32, s32, u64, s64, usize, ssize, f32, f64 and bool",
        });
    }
}

std::unique_ptr<ast::Block> Parser::_parse_block() {
    std::vector<std::unique_ptr<ast::Node>> statements;

    const auto own_scope = _enter_scope();
    _consume(Token::Type::Indentation);

    while (true) {
        const auto& current = _current();
        if (current.type() == Token::Type::EndOfFile) {
            throw utils::Error(reports::UnexpectedEndOfTokens{
                .last_token_span = _tokens.back().span(),
            });
        }
        if (current.type() == Token::Type::Dedentation) {
            break;
        }

        try {
            statements.push_back(_parse_block_statement());
        } catch (const utils::Error<reports::UnexpectedEndOfTokens>&) {
            // Propagate this error and don't try to recover here.
            throw;
        } catch (const utils::SourceError& error) {
            _diagnostics.report(error.report());
            _recover_block();
        }
    }

    _consume(Token::Type::Dedentation);
    _exit_scope();

    // Catch the case where the statement list is empty and thus can't return a valid span.
    if (statements.empty()) {
        return std::make_unique<ast::Block>(std::move(statements), Span(_source, 0, 0), own_scope);
    }

    const auto span = statements.front()->span().join(statements.back()->span());

    return std::make_unique<ast::Block>(std::move(statements), span, own_scope);
}

std::unique_ptr<ast::Node> Parser::_parse_block_statement() {
    std::unique_ptr<ast::Node> result;

    const auto& consumed = _consume_any();
    if (consumed.type() == Token::Type::Return) {
        result = _parse_return(consumed);
        _consume(Token::Type::Newline);
    } else if (consumed.type() == Token::Type::Identifier) {
        const auto& current = _current();
        if (current.type() == Token::Type::LParent) {
            result = _parse_call(consumed);
        } else if (current.type() == Token::Type::EqualSign) {
            result = _parse_assign(consumed);
        } else if (current.type() == Token::Type::At) {
            result = _parse_variable(consumed);
        } else {
            throw utils::Error(reports::UnexpectedToken{
                .got = current.describe(),
                .expected = {
                    .value = "'(', '=' or '@'",
                    .span = current.span(),
                },
                .explanation = "A statement that starts with a name is a call, assignment or variable",
            });
        }
        _consume(Token::Type::Newline);
    } else if (consumed.type() == Token::Type::If) {
        result = _parse_if(consumed);
        // Don't need to consume a newline, as the then node already parsed it
    } else if (consumed.type() == Token::Type::While) {
        result = _parse_while(consumed);
        // Don't need to consume a newline, as the then node already parsed it
    } else {
        throw utils::Error(reports::UnexpectedToken{
            .got = consumed.describe(),
            .expected = {
                .value = "a statement",
                .span = consumed.span(),
            },
            .explanation = "A statement is a return, if, while, variable, assignment or call",
        });
    }

    return result;
}

void Parser::_recover_block() {
    while (true) {
        const auto& current = _current();
        switch (current.type()) {
            case Token::Type::Dedentation:
            case Token::Type::Return:
            case Token::Type::EndOfFile: return;
            default: _next();
        }
    }
}

std::unique_ptr<ast::Return> Parser::_parse_return(const Token& keyword) {
    auto expression = _parse_expression();

    const auto span = keyword.span().join(expression->span());

    return std::make_unique<ast::Return>(std::move(expression), span);
}

std::unique_ptr<ast::If> Parser::_parse_if(const Token& keyword) {
    auto expression = _parse_expression();

    _consume(Token::Type::Colon);

    std::unique_ptr<ast::Node> branch;
    if (_try_consume(Token::Type::Newline)) {
        branch = _parse_block();
    } else {
        branch = _parse_block_statement();
    }

    auto span = keyword.span().join(branch->span());

    if (!_try_consume(Token::Type::Else)) {
        return std::make_unique<ast::If>(std::move(expression), std::move(branch), nullptr, span);
    }

    if (const auto token = _try_consume(Token::Type::If)) {
        return std::make_unique<ast::If>(std::move(expression), std::move(branch), _parse_if(*token), span);
    }

    _consume(Token::Type::Colon);

    std::unique_ptr<ast::Node> next;
    if (_try_consume(Token::Type::Newline)) {
        next = _parse_block();
    } else {
        next = _parse_block_statement();
    }

    span = keyword.span().join(next->span());

    return std::make_unique<ast::If>(std::move(expression), std::move(branch), std::move(next), span);
}

std::unique_ptr<ast::While> Parser::_parse_while(const Token& keyword) {
    auto expression = _parse_expression();

    _consume(Token::Type::Colon);

    std::unique_ptr<ast::Node> then;
    if (_try_consume(Token::Type::Newline)) {
        then = _parse_block();
    } else {
        then = _parse_block_statement();
    }

    const auto span = keyword.span().join(then->span());

    return std::make_unique<ast::While>(std::move(expression), std::move(then), span);
}

std::unique_ptr<ast::Assign> Parser::_parse_assign(const Token& name) {
    const auto identifier = ast::Identifier(name, ast::Identifier::Kind::Variable, name.span());

    _consume(Token::Type::EqualSign);

    auto expression = _parse_expression();

    const auto span = name.span().join(expression->span());

    return std::make_unique<ast::Assign>(identifier, std::move(expression), span);
}

std::unique_ptr<ast::Variable> Parser::_parse_variable(const Token& name) {
    const auto identifier = ast::Identifier(name, ast::Identifier::Kind::Variable, name.span());

    auto [type, type_span] = _parse_type();

    _consume(Token::Type::EqualSign);

    auto expression = _parse_expression();

    const auto span = name.span().join(expression->span());

    return std::make_unique<ast::Variable>(identifier, type, std::move(expression), span);
}

std::unique_ptr<ast::Call> Parser::_parse_call(const Token& name) {
    const auto identifier = ast::Identifier(name, ast::Identifier::Kind::Function, name.span());

    _consume(Token::Type::LParent);

    std::vector<std::unique_ptr<ast::Node>> arguments;
    while (true) {
        const auto& current = _current();
        if (current.type() == Token::Type::EndOfFile) {
            throw utils::Error(reports::UnexpectedEndOfTokens{
                .last_token_span = _tokens.back().span(),
            });
        }
        if (current.type() == Token::Type::RParent) {
            break;
        }

        if (!arguments.empty()) {
            _consume(Token::Type::Comma);
        }

        arguments.push_back(_parse_expression());
    }

    const auto end_token = _consume(Token::Type::RParent);

    const auto span = name.span().join(end_token.span());

    return std::make_unique<ast::Call>(identifier, std::move(arguments), span);
}

std::unique_ptr<ast::Node> Parser::_parse_expression() {
    return _parse_logical_or();
}

std::unique_ptr<ast::Node> Parser::_parse_logical_or() {
    auto expression = _parse_logical_and();

    while (const auto op = _try_consume(Token::Type::Or)) {
        auto rhs = _parse_logical_and();

        const auto span = expression->span().join(rhs->span());

        expression =
            std::make_unique<ast::Binary>(std::move(expression), ast::Binary::Operator::Or, std::move(rhs), span);
    }

    return expression;
}

std::unique_ptr<ast::Node> Parser::_parse_logical_and() {
    auto expression = _parse_equality();

    while (const auto op = _try_consume(Token::Type::And)) {
        auto rhs = _parse_equality();

        const auto span = expression->span().join(rhs->span());

        expression =
            std::make_unique<ast::Binary>(std::move(expression), ast::Binary::Operator::And, std::move(rhs), span);
    }

    return expression;
}

std::unique_ptr<ast::Node> Parser::_parse_equality() {
    auto expression = _parse_relation();

    while (auto op = _try_consume(_is_equality_operator)) {
        const auto type = _to_binary_operator(op.value());

        auto rhs = _parse_relation();

        const auto span = expression->span().join(rhs->span());

        expression = std::make_unique<ast::Binary>(std::move(expression), type, std::move(rhs), span);
    }

    return expression;
}

std::unique_ptr<ast::Node> Parser::_parse_relation() {
    auto expression = _parse_term();

    while (auto op = _try_consume(_is_relational_operator)) {
        const auto type = _to_binary_operator(op.value());

        auto rhs = _parse_term();

        const auto span = expression->span().join(rhs->span());

        expression = std::make_unique<ast::Binary>(std::move(expression), type, std::move(rhs), span);
    }

    return expression;
}

std::unique_ptr<ast::Node> Parser::_parse_term() {
    auto expression = _parse_factor();

    while (auto op = _try_consume(_is_term_operator)) {
        const auto type = _to_binary_operator(op.value());

        auto rhs = _parse_factor();

        const auto span = expression->span().join(rhs->span());

        expression = std::make_unique<ast::Binary>(std::move(expression), type, std::move(rhs), span);
    }

    return expression;
}

std::unique_ptr<ast::Node> Parser::_parse_factor() {
    auto expression = _parse_unary();

    while (auto op = _try_consume(_is_factor_operator)) {
        const auto type = _to_binary_operator(op.value());

        auto rhs = _parse_unary();

        const auto span = expression->span().join(rhs->span());

        expression = std::make_unique<ast::Binary>(std::move(expression), type, std::move(rhs), span);
    }

    return expression;
}

std::unique_ptr<ast::Node> Parser::_parse_unary() {
    const auto op = _try_consume(_is_unary_operator);
    if (!op) {
        return _parse_primary();
    }

    const auto type = _to_unary_operator(op.value());

    auto expression = _parse_unary();

    const auto span = op->span().join(expression->span());

    return std::make_unique<ast::Unary>(type, std::move(expression), span);
}

std::unique_ptr<ast::Node> Parser::_parse_primary() {
    const auto& consumed = _consume_any();
    if (consumed.type() == Token::Type::Numeric) {
        auto node = std::make_unique<ast::Immediate>(consumed, ast::Immediate::Kind::Numeric, consumed.span());
        if (_current().type() != Token::Type::At) {
            return node;
        }

        const auto [type, type_span] = _parse_type();

        const auto span = consumed.span().join(type_span);

        return std::make_unique<ast::Cast>(std::move(node), type, span);
    }

    if (consumed.type() == Token::Type::Identifier) {
        if (_current().type() == Token::Type::LParent) {
            return _parse_call(consumed);
        }

        return std::make_unique<ast::Identifier>(consumed, ast::Identifier::Kind::Variable, consumed.span());
    }

    if (consumed.type() == Token::Type::True || consumed.type() == Token::Type::False) {
        return std::make_unique<ast::Immediate>(consumed, ast::Immediate::Kind::Boolean, consumed.span());
    }

    if (consumed.type() == Token::Type::LParent) {
        auto expression = _parse_expression();
        _consume(Token::Type::RParent);
        return expression;
    }

    throw utils::Error(reports::UnexpectedToken{
        .got = consumed.describe(),
        .expected = {
            .value = "an expression",
            .span = consumed.span(),
        },
    });
}

std::shared_ptr<sem::SymbolTable> Parser::_current_scope() {
    return _scopes.top();
}

std::shared_ptr<sem::SymbolTable> Parser::_enter_scope() {
    if (_scopes.empty()) {
        return _scopes.emplace(std::make_shared<sem::SymbolTable>());
    }

    return _scopes.emplace(std::make_shared<sem::SymbolTable>(_current_scope()));
}

void Parser::_exit_scope() {
    if (_scopes.empty()) {
        throw utils::InternalError("The root scope can't be exited");
    }

    _scopes.pop();
}

const Token& Parser::_current() {
    if (_position >= _tokens.size()) {
        throw utils::Error(reports::UnexpectedEndOfTokens{
            .last_token_span = _tokens.back().span(),
        });
    }

    return _tokens[_position];
}

void Parser::_next() {
    if (_position >= _tokens.size()) {
        throw utils::Error(reports::UnexpectedEndOfTokens{
            .last_token_span = _tokens.back().span(),
        });
    }

    _position++;
}

const Token& Parser::_consume_any() {
    const auto& current = _current();
    _next();
    return current;
}

const Token& Parser::_consume(const Token::Type type) {
    const auto& current = _current();
    _next();

    if (current.type() != type) {
        throw utils::Error(reports::UnexpectedToken{
            .got = current.describe(),
            .expected = {
                .value = Token::describe_expected(type),
                .span = current.span(),
            },
        });
    }

    return current;
}

std::optional<Token> Parser::_try_consume(const std::function<bool(const Token&)>& predicate) {
    const auto& current = _current();

    if (!predicate(current)) {
        return std::nullopt;
    }

    _next();

    return current;
}

std::optional<Token> Parser::_try_consume(const Token::Type type) {
    const auto& current = _current();

    if (current.type() != type) {
        return std::nullopt;
    }

    _next();

    return current;
}

ast::Binary::Operator Parser::_to_binary_operator(const Token& token) {
    switch (token.type()) {
        case Token::Type::Slash: return ast::Binary::Operator::Div;
        case Token::Type::Asterisk: return ast::Binary::Operator::Mul;
        case Token::Type::Plus: return ast::Binary::Operator::Add;
        case Token::Type::Minus: return ast::Binary::Operator::Sub;
        case Token::Type::GreaterThan: return ast::Binary::Operator::GreaterThan;
        case Token::Type::LessThan: return ast::Binary::Operator::LessThan;
        case Token::Type::GreaterEqual: return ast::Binary::Operator::GreaterEqual;
        case Token::Type::LessEqual: return ast::Binary::Operator::LessEqual;
        case Token::Type::Equal: return ast::Binary::Operator::Equal;
        case Token::Type::NotEqual: return ast::Binary::Operator::NotEqual;
        default: std::unreachable();
    }
}

ast::Unary::Operator Parser::_to_unary_operator(const Token& token) {
    switch (token.type()) {
        case Token::Type::Minus: return ast::Unary::Operator::Negate;
        case Token::Type::Plus: return ast::Unary::Operator::Plus;
        default: std::unreachable();
    }
}

bool Parser::_is_factor_operator(const Token& token) {
    return token.type() == Token::Type::Asterisk || token.type() == Token::Type::Slash;
}

bool Parser::_is_equality_operator(const Token& token) {
    return token.type() == Token::Type::Equal || token.type() == Token::Type::NotEqual;
}

bool Parser::_is_relational_operator(const Token& token) {
    return token.type() == Token::Type::GreaterThan || token.type() == Token::Type::LessThan ||
        token.type() == Token::Type::LessEqual || token.type() == Token::Type::GreaterEqual;
}

bool Parser::_is_term_operator(const Token& token) {
    return token.type() == Token::Type::Plus || token.type() == Token::Type::Minus;
}

bool Parser::_is_unary_operator(const Token& token) {
    return token.type() == Token::Type::Plus || token.type() == Token::Type::Minus;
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
