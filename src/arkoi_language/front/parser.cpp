#include "arkoi_language/front/parser.hpp"

#include <algorithm>

#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/sem/symbol_table.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/reports.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace pretty_diagnostics;
using namespace arkoi::front;
using namespace arkoi;

static std::optional<sem::Type> keyword_type(Token::Type type) {
    switch (type) {
        case Token::Type::U8: return sem::U8_TYPE;
        case Token::Type::S8: return sem::S8_TYPE;
        case Token::Type::U16: return sem::U16_TYPE;
        case Token::Type::S16: return sem::S16_TYPE;
        case Token::Type::U32: return sem::U32_TYPE;
        case Token::Type::S32: return sem::S32_TYPE;
        case Token::Type::U64: return sem::U64_TYPE;
        case Token::Type::S64: return sem::S64_TYPE;
        case Token::Type::USize: return sem::USIZE_TYPE;
        case Token::Type::SSize: return sem::SSIZE_TYPE;
        case Token::Type::F32: return sem::F32_TYPE;
        case Token::Type::F64: return sem::F64_TYPE;
        case Token::Type::Bool: return sem::BOOL_TYPE;
        default: return std::nullopt;
    }
}

Parser::Parser(const std::shared_ptr<Source>& source, std::vector<Token>&& tokens, DiagnosticSink& diagnostics) :
    _source(source),
    _diagnostics(diagnostics),
    _tokens(std::move(tokens)) {
    std::erase_if(_tokens, [](const auto& token) { return token.type() == Token::Type::Comment; });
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

    if (current.type() == Token::Type::Extern) {
        return _parse_extern_function(current);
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
            case Token::Type::Extern:
            case Token::Type::EndOfFile: return;
            default: _next();
        }
    }
}

std::unique_ptr<ast::Function> Parser::_parse_function(const Token& keyword) {
    const auto own_scope = _enter_scope();

    auto convention = _parse_convention();

    auto signature = _parse_signature(own_scope);

    _consume(Token::Type::Colon);

    _consume(Token::Type::Newline);

    auto block = _parse_block();

    _exit_scope();

    const auto span = keyword.span().join(block->span());

    return std::make_unique<ast::Function>(std::move(convention), std::move(signature), std::move(block), span);
}

std::unique_ptr<ast::ExternFunction> Parser::_parse_extern_function(const Token& keyword) {
    _consume(Token::Type::Fun);

    const auto own_scope = _enter_scope();

    auto convention = _parse_convention();
    if (!convention) {
        throw utils::Error(reports::UnexpectedToken{
            .got = _current().describe(),
            .expected = {
                .value = "the calling convention in brackets",
                .span = _current().span(),
            },
            .explanation = "A function with extern must name its calling convention, such as extern fun[c]",
        });
    }

    auto signature = _parse_signature(own_scope);

    // The function is defined elsewhere, so the line ends after the return type.
    if (_current().type() != Token::Type::Newline) {
        throw utils::Error(reports::UnexpectedToken{
            .got = _current().describe(),
            .expected = {
                .value = Token::describe_expected(Token::Type::Newline),
                .span = _current().span(),
            },
            .explanation = "A function with extern has no block, as it's defined elsewhere",
        });
    }

    _consume(Token::Type::Newline);

    _exit_scope();

    const auto span = keyword.span().join(signature.type().span);

    return std::make_unique<ast::ExternFunction>(std::move(*convention), std::move(signature), span);
}

ast::Signature Parser::_parse_signature(std::shared_ptr<sem::SymbolTable> table) {
    const auto& name = _consume(Token::Type::Identifier);
    auto identifier = ast::Identifier(name, ast::Identifier::Kind::Function, name.span());

    auto parameters = _parse_parameters();

    auto return_type = _parse_type();

    return { std::move(identifier), std::move(parameters), std::move(return_type), std::move(table) };
}

std::optional<Spanned<sem::CallingConvention>> Parser::_parse_convention() {
    if (!_try_consume(Token::Type::LBracket)) {
        return std::nullopt;
    }

    const auto& name = _consume(Token::Type::Identifier);

    const auto convention = sem::lookup_convention(name.span().substr());
    if (!convention) {
        throw utils::Error(reports::UnexpectedToken{
            .got = name.describe(),
            .expected = {
                .value = "the name of a calling convention",
                .span = name.span(),
            },
            .explanation = "The calling conventions are arkoi and c",
        });
    }

    _consume(Token::Type::RBracket);

    return Spanned{
        .value = *convention,
        .span = name.span(),
    };
}

std::vector<ast::Parameter> Parser::_parse_parameters() {
    std::vector<ast::Parameter> parameters;

    _consume(Token::Type::LParent);

    // An invalid parameter is left out, thus the parameters don't tell whether a comma must follow
    auto is_first = true;
    while (true) {
        const auto& current = _current();
        if (current.type() == Token::Type::RParent) {
            break;
        }

        if (!is_first) {
            _consume(Token::Type::Comma);
        }
        is_first = false;

        try {
            parameters.push_back(_parse_parameter());
        } catch (const utils::SourceError& error) {
            _recover_parameters();
            if (_current().type() == Token::Type::EndOfFile) {
                // Nothing is left to continue with, so the program reports the error
                throw;
            }

            _diagnostics.report(error.report());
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
    if (const auto mut = _try_consume(Token::Type::Mut)) {
        _diagnostics.report(reports::MutableParameter{
            .mut_span = mut->span(),
        });
    }

    const auto& name = _consume(Token::Type::Identifier);
    const auto identifier = ast::Identifier(name, ast::Identifier::Kind::Variable, name.span());

    const auto type = _parse_type();

    const auto span = name.span().join(type.span);

    return { identifier, type, span };
}

Spanned<sem::Type> Parser::_parse_type() {
    const auto& start_token = _consume(Token::Type::At);

    // A pointer has an asterisk before the type it points to (e.g. @*u8)
    const auto asterisk = _try_consume(Token::Type::Asterisk);

    const auto token = _consume_any();

    const auto type = keyword_type(token.type());
    if (!type) {
        throw utils::Error(reports::UnexpectedToken{
            .got = token.describe(),
            .expected = {
                .value = "the name of a type",
                .span = token.span(),
            },
            .explanation = token.type() == Token::Type::Auto
                ? "Only a variable can be @auto, as only its value tells the type"
                : "The types are u8, s8, u16, s16, u32, s32, u64, s64, usize, ssize, f32, f64, bool and *u8",
        });
    }

    const auto span = start_token.span().join(token.span());
    if (!asterisk) {
        return {
            .value = *type,
            .span = span,
        };
    }

    if (token.type() != Token::Type::U8) {
        throw utils::Error(reports::UnexpectedToken{
            .got = token.describe(),
            .expected = {
                .value = Token::describe_expected(Token::Type::U8),
                .span = token.span(),
            },
            .explanation = "For now, a pointer can only point to u8, which is a text for the functions of C",
        });
    }

    return {
        .value = sem::Pointer(*type),
        .span = span,
    };
}

std::unique_ptr<ast::Block> Parser::_parse_block() {
    std::vector<std::unique_ptr<ast::Node>> statements;

    const auto own_scope = _enter_scope();
    _consume(Token::Type::Indentation);

    while (true) {
        const auto& current = _current();
        if (current.type() == Token::Type::Dedentation) {
            break;
        }

        try {
            statements.push_back(_parse_block_statement());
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
    } else if (consumed.type() == Token::Type::Mut) {
        result = _parse_variable(consumed);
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

std::unique_ptr<ast::Variable> Parser::_parse_variable(const Token& first) {
    const auto is_mutable = first.type() == Token::Type::Mut;
    const auto& name = is_mutable ? _consume(Token::Type::Identifier) : first;
    const auto identifier = ast::Identifier(name, ast::Identifier::Kind::Variable, name.span());

    const auto type = _parse_variable_type();

    _consume(Token::Type::EqualSign);

    auto expression = _parse_expression();

    const auto span = first.span().join(expression->span());

    return std::make_unique<ast::Variable>(identifier, type, is_mutable, std::move(expression), span);
}

Spanned<ast::VariableType> Parser::_parse_variable_type() {
    if (_peek().type() != Token::Type::Auto) {
        const auto type = _parse_type();
        return {
            .value = type.value,
            .span = type.span,
        };
    }

    const auto& start_token = _consume(Token::Type::At);
    const auto& auto_token = _consume(Token::Type::Auto);
    return {
        .value = ast::Auto{ },
        .span = start_token.span().join(auto_token.span()),
    };
}

std::unique_ptr<ast::Call> Parser::_parse_call(const Token& name) {
    const auto identifier = ast::Identifier(name, ast::Identifier::Kind::Function, name.span());

    _consume(Token::Type::LParent);

    std::vector<std::unique_ptr<ast::Node>> arguments;
    while (true) {
        const auto& current = _current();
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
    auto expression = _parse_logical_not();

    while (const auto op = _try_consume(Token::Type::And)) {
        auto rhs = _parse_logical_not();

        const auto span = expression->span().join(rhs->span());

        expression =
            std::make_unique<ast::Binary>(std::move(expression), ast::Binary::Operator::And, std::move(rhs), span);
    }

    return expression;
}

std::unique_ptr<ast::Node> Parser::_parse_logical_not() {
    const auto op = _try_consume(Token::Type::Not);
    if (!op) {
        return _parse_equality();
    }

    auto expression = _parse_logical_not();

    const auto span = op->span().join(expression->span());

    return std::make_unique<ast::Unary>(ast::Unary::Operator::Not, std::move(expression), span);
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
    switch (_current().type()) {
        case Token::Type::At: return _parse_cast();
        case Token::Type::Integer: return _parse_immediate(ast::Immediate::Kind::Integer);
        case Token::Type::Floating: return _parse_immediate(ast::Immediate::Kind::Floating);
        case Token::Type::Character: return _parse_immediate(ast::Immediate::Kind::Character);
        case Token::Type::True:
        case Token::Type::False: return _parse_immediate(ast::Immediate::Kind::Boolean);
        case Token::Type::Text: return _parse_immediate(ast::Immediate::Kind::Text);
        case Token::Type::Identifier: return _parse_identifier();
        case Token::Type::LParent: return _parse_group();
        default: {
            const auto& consumed = _consume_any();
            throw utils::Error(reports::UnexpectedToken{
                .got = consumed.describe(),
                .expected = {
                    .value = "an expression",
                    .span = consumed.span(),
                },
            });
        }
    }
}

std::unique_ptr<ast::Cast> Parser::_parse_cast() {
    const auto type = _parse_type();

    _consume(Token::Type::LParent);
    auto expression = _parse_expression();
    const auto& end = _consume(Token::Type::RParent);

    const auto span = type.span.join(end.span());

    return std::make_unique<ast::Cast>(std::move(expression), type, span);
}

std::unique_ptr<ast::Immediate> Parser::_parse_immediate(const ast::Immediate::Kind kind) {
    const auto& consumed = _consume_any();
    return std::make_unique<ast::Immediate>(consumed, kind, consumed.span());
}

std::unique_ptr<ast::Node> Parser::_parse_identifier() {
    const auto& name = _consume(Token::Type::Identifier);
    if (_current().type() == Token::Type::LParent) {
        return _parse_call(name);
    }

    return std::make_unique<ast::Identifier>(name, ast::Identifier::Kind::Variable, name.span());
}

std::unique_ptr<ast::Node> Parser::_parse_group() {
    _consume(Token::Type::LParent);
    auto expression = _parse_expression();
    _consume(Token::Type::RParent);

    return expression;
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
    return _tokens[_position];
}

const Token& Parser::_peek() {
    // The end of the file is the last token, so it is also the one after itself
    return _tokens[std::min(_position + 1, _tokens.size() - 1)];
}

void Parser::_next() {
    // The end of the file is never consumed, so there is always a current token
    if (_current().type() != Token::Type::EndOfFile) {
        _position++;
    }
}

const Token& Parser::_consume_any() {
    const auto& current = _current();
    _next();
    return current;
}

const Token& Parser::_consume(const Token::Type type) {
    const auto& current = _current();
    if (current.type() != type) {
        throw utils::Error(reports::UnexpectedToken{
            .got = current.describe(),
            .expected = {
                .value = Token::describe_expected(type),
                .span = current.span(),
            },
        });
    }

    _next();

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
        case Token::Type::AsteriskPercent: return ast::Binary::Operator::WrappingMul;
        case Token::Type::PlusPercent: return ast::Binary::Operator::WrappingAdd;
        case Token::Type::MinusPercent: return ast::Binary::Operator::WrappingSub;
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
    return token.type() == Token::Type::Asterisk || token.type() == Token::Type::Slash ||
        token.type() == Token::Type::AsteriskPercent;
}

bool Parser::_is_equality_operator(const Token& token) {
    return token.type() == Token::Type::Equal || token.type() == Token::Type::NotEqual;
}

bool Parser::_is_relational_operator(const Token& token) {
    return token.type() == Token::Type::GreaterThan || token.type() == Token::Type::LessThan ||
        token.type() == Token::Type::LessEqual || token.type() == Token::Type::GreaterEqual;
}

bool Parser::_is_term_operator(const Token& token) {
    return token.type() == Token::Type::Plus || token.type() == Token::Type::Minus ||
        token.type() == Token::Type::PlusPercent || token.type() == Token::Type::MinusPercent;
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
