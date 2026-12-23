#include "arkoi_language/sem/type_resolver.hpp"

#include <format>
#include <optional>
#include <utility>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/reports.hpp"
#include "arkoi_language/utils/utils.hpp"
#include "arkoi_language/sem/numeric_literal.hpp"

using namespace arkoi::sem;
using namespace arkoi;

static constexpr Integral BOOL_PROMOTED_INT_TYPE = S32_TYPE;

static Integral promote_to_integral(const Type& type) {
    return type.visit(match{
        [](const Integral& integral) -> Integral { return integral; },
        [](const Boolean&) -> Integral { return BOOL_PROMOTED_INT_TYPE; },
        [](const auto&) -> Integral {
            throw utils::InternalError("Only integers and booleans can be promoted to an integer");
        },
    });
}

void TypeResolver::resolve() {
    visit(_program);
}

void TypeResolver::visit(ast::Program& node) {
    // At first all signatures are resolved, as functions can be called before their definition.
    for (const auto& statement : node.statements()) {
        statement->visit(match{
            [&](ast::Function& function) {
                _resolve_signature(function.signature());
                if (function.signature().is_main()) {
                    _check_main(function);
                }
            },
            [&](ast::ExternFunction& function) {
                _resolve_signature(function.signature());
                if (function.signature().is_main()) {
                    _check_main(function);
                }
            },
            // The program only contains functions.
            [](const auto&) { },
        });
    }

    for (const auto& statement : node.statements()) {
        statement->accept(*this);
    }
}

void TypeResolver::_resolve_signature(ast::Signature& signature) {
    for (auto& parameter : signature.parameters()) {
        parameter.accept(*this);
    }

    auto& function = std::get<Function>(*signature.name().symbol());
    function.set_return_type(signature.type().value);
}

void TypeResolver::_check_main(const ast::Function& node) {
    const auto& convention = node.convention();
    if (convention && convention->value != CallingConvention::C) {
        _diagnostics.report(reports::MainWithoutCConvention{
            .convention = {
                .value = convention->value,
                .span = convention->span,
            },
        });
    }

    const auto& parameters = node.signature().parameters();
    if (!parameters.empty()) {
        _diagnostics.report(reports::MainWithParameters{
            .parameters_span = parameters.front().span().join(parameters.back().span()),
        });
    }

    const auto& type = node.signature().type();
    if (!std::holds_alternative<Integral>(type.value)) {
        _diagnostics.report(reports::MainWithoutExitCode{
            .type = {
                .value = type.value,
                .span = type.span,
            },
        });
    }
}

void TypeResolver::_check_main(const ast::ExternFunction& node) {
    _diagnostics.report(reports::ExternMain{
        .span = node.span(),
    });
}

void TypeResolver::visit(ast::Function& node) {
    const auto& function = std::get<Function>(*node.signature().name().symbol());
    _return_type = function.return_type();

    node.block()->accept(*this);
}

void TypeResolver::visit(ast::Block& node) {
    for (const auto& statement : node.statements()) {
        statement->accept(*this);
    }
}

void TypeResolver::visit(ast::Parameter& node) {
    auto& variable = std::get<Variable>(*node.name().symbol());
    variable.set_type(node.type().value);
}

void TypeResolver::visit(ast::Immediate& node) {
    switch (node.kind()) {
        case ast::Immediate::Kind::Numeric: return _visit_numeric(node);
        case ast::Immediate::Kind::Boolean: return _visit_boolean(node);
        case ast::Immediate::Kind::Text: return _visit_text(node);
    }
}

void TypeResolver::_visit_numeric(ast::Immediate& node) {
    // We can only use type hints that are arithmetic (int, floats, etc.) thus we
    // disregard non-arithmetic type hints
    std::optional<Type> hint;
    if (_hint_type.has_value() && _hint_type.value().is_arithmetic()) {
        hint = _hint_type;
    }

    // Only a placeholder that is kept after an error, so the rest of the program is still checked
    auto type = hint.value_or(S32_TYPE);
    try {
        const auto parsed = parse_numeric(node);

        // The default type is the fallback whenever there is no usable type hint
        const auto resolved = hint.value_or(infer_default_numeric_type(parsed));

        if (fits_numeric_type(parsed, resolved)) {
            type = resolved;
        } else {
            _diagnostics.report(describe_not_representable(node.value(), parsed, resolved));
        }
    } catch (const utils::SourceError& error) {
        _diagnostics.report(error.report());
    }

    node.set_type(type);
    _current_type = type;
}

void TypeResolver::_visit_boolean(ast::Immediate& node) {
    node.set_type(BOOL_TYPE);
    _current_type = node.type();
}

void TypeResolver::_visit_text(ast::Immediate& node) {
    node.set_type(Pointer(U8_TYPE));
    _current_type = node.type();
}

void TypeResolver::visit(ast::Variable& node) {
    const auto& var_type = node.type().value;

    // Set the symbols type to the nodes type
    auto& variable_symbol = std::get<Variable>(*node.name().symbol());
    variable_symbol.set_type(var_type);

    const auto expr_type = _resolve_type(*node.expression(), var_type);
    if (expr_type == var_type) {
        return;
    }

    auto casted_expression = _cast(node.expression(), expr_type, var_type);
    node.set_expression(std::move(casted_expression));
}

void TypeResolver::visit(ast::Return& node) {
    const auto& ret_type = _return_type.value();
    node.set_type(ret_type);

    const auto expr_type = _resolve_type(*node.expression(), ret_type);
    if (expr_type == ret_type) {
        return;
    }

    auto casted_expression = _cast(node.expression(), expr_type, ret_type);
    node.set_expression(std::move(casted_expression));
}

void TypeResolver::visit(ast::Identifier& node) {
    if (node.kind() == ast::Identifier::Kind::Function) {
        const auto& function = std::get<Function>(*node.symbol());
        _current_type = function.return_type();
    } else if (node.kind() == ast::Identifier::Kind::Variable) {
        const auto& variable = std::get<Variable>(*node.symbol());
        _current_type = variable.type();
    } else {
        throw utils::InternalError("This kind of identifier is not yet implemented");
    }
}

void TypeResolver::visit(ast::Binary& node) {
    Type left = BOOL_TYPE;
    Type right = BOOL_TYPE;
    if (node.is_logical()) {
        left = _resolve_type(*node.left(), BOOL_TYPE);
        right = _resolve_type(*node.right(), BOOL_TYPE);
    } else {
        const auto left_required_hint = _requires_type_hint(*node.left());
        const auto right_requires_hint = _requires_type_hint(*node.right());

        if (left_required_hint && !right_requires_hint) {
            right = _resolve_type(*node.right(), std::nullopt);
            left = _resolve_type(*node.left(), right);
        } else if (!left_required_hint && right_requires_hint) {
            left = _resolve_type(*node.left(), std::nullopt);
            right = _resolve_type(*node.right(), left);
        } else {
            auto target_type = _hint_type;

            // A comparisons expected type describes its boolean result, never its operands
            if (node.is_comparison()) {
                target_type = std::nullopt;
            }

            left = _resolve_type(*node.left(), target_type);
            right = _resolve_type(*node.right(), target_type);
        }
    }

    // The operands of a logical operation are converted to booleans instead, which reports any other type
    if (!node.is_logical()) {
        const auto valid_left = _check_operand(left, node.left()->span());
        const auto valid_right = _check_operand(right, node.right()->span());

        // Only a placeholder that is kept after an error, so the rest of the program is still checked
        if (!valid_left || !valid_right) {
            const auto placeholder = node.is_comparison() ? Type(BOOL_TYPE) : _hint_type.value_or(S32_TYPE);
            node.set_op_type(placeholder);
            node.set_result_type(placeholder);
            _current_type = placeholder;
            return;
        }
    }

    switch (node.op()) {
        case ast::Binary::Operator::GreaterThan:
        case ast::Binary::Operator::LessThan:
        case ast::Binary::Operator::GreaterEqual:
        case ast::Binary::Operator::LessEqual:
        case ast::Binary::Operator::Equal:
        case ast::Binary::Operator::NotEqual: {
            const auto converted_type = _arithmetic_conversion(left, right);
            node.set_op_type(converted_type);
            node.set_result_type(BOOL_TYPE);
            _current_type = BOOL_TYPE;
            break;
        }

        case ast::Binary::Operator::And:
        case ast::Binary::Operator::Or: {
            node.set_op_type(BOOL_TYPE);
            node.set_result_type(BOOL_TYPE);
            _current_type = BOOL_TYPE;
            break;
        }

        default: {
            const auto converted_type = _arithmetic_conversion(left, right);
            node.set_op_type(converted_type);
            node.set_result_type(converted_type);
            _current_type = converted_type;
            break;
        }
    }

    if (left != node.op_type()) {
        auto casted_left = _cast(node.left(), left, node.op_type());
        node.set_left(std::move(casted_left));
    }

    if (right != node.op_type()) {
        auto casted_right = _cast(node.right(), right, node.op_type());
        node.set_right(std::move(casted_right));
    }
}

void TypeResolver::visit(ast::Unary& node) {
    const auto expression_type = _resolve_type(*node.expression(), _hint_type);

    // Only a placeholder that is kept after an error, so the rest of the program is still checked
    if (!_check_operand(expression_type, node.expression()->span())) {
        const auto placeholder = _hint_type.value_or(S32_TYPE);
        node.set_result_type(placeholder);
        _current_type = placeholder;
        return;
    }

    // Like the operands of a binary operation, the operand is promoted (e.g. a u8 or bool to a s32), which is also the
    // only effect of a plus.
    const auto result_type = _arithmetic_conversion(expression_type, expression_type);
    if (expression_type != result_type) {
        auto casted_expression = _cast(node.expression(), expression_type, result_type);
        node.set_expression(std::move(casted_expression));
    }

    node.set_result_type(result_type);
    _current_type = result_type;
}

void TypeResolver::visit(ast::Cast& node) {
    const auto& to_type = node.to().value;

    const auto expr_type = _resolve_type(*node.expression(), to_type);
    node.set_from(expr_type);

    _check_conversion(expr_type, to_type, node.expression()->span());

    _current_type = to_type;
}

void TypeResolver::visit(ast::Assign& node) {
    const auto assignee_type = _resolve_type(node.name(), std::nullopt);
    const auto expr_type = _resolve_type(*node.expression(), assignee_type);

    if (assignee_type == expr_type) {
        return;
    }

    auto casted_expression = _cast(node.expression(), expr_type, assignee_type);
    node.set_expression(std::move(casted_expression));
}

void TypeResolver::visit(ast::Call& node) {
    const auto return_type = _resolve_type(node.name(), std::nullopt);

    const auto& function = std::get<Function>(*node.name().symbol());
    const auto expected_count = function.parameters().size();
    const auto count = node.arguments().size();

    if (expected_count != count) {
        _diagnostics.report(reports::WrongArgumentCount{
            .name = node.name().value().span().substr(),
            .expected = {
                .value = std::format("{} argument{}", expected_count, expected_count == 1 ? "" : "s"),
                .span = node.span(),
            },
            .got = count,
        });

        // The type of the call is known anyway, so the rest of the program is still checked
        _current_type = return_type;
        return;
    }

    for (size_t index = 0; index < node.arguments().size(); index++) {
        auto& argument = node.arguments()[index];

        const auto& param_type = function.parameters()[index]->type();
        const auto arg_type = _resolve_type(*argument, param_type);

        if (arg_type == param_type) {
            continue;
        }

        // Replace the argument with its implicit conversion.
        auto casted_argument = _cast(argument, arg_type, param_type);
        node.arguments()[index] = std::move(casted_argument);
    }

    _current_type = return_type;
}

void TypeResolver::visit(ast::If& node) {
    const auto cond_type = _resolve_type(*node.condition(), BOOL_TYPE);

    if (!std::holds_alternative<Boolean>(cond_type)) {
        auto casted_condition = _cast(node.condition(), cond_type, BOOL_TYPE);
        node.set_condition(std::move(casted_condition));
    }

    node.branch()->accept(*this);

    if (node.next()) {
        node.next()->accept(*this);
    }
}

void TypeResolver::visit(ast::While& node) {
    const auto cond_type = _resolve_type(*node.condition(), BOOL_TYPE);

    if (!std::holds_alternative<Boolean>(cond_type)) {
        auto casted_condition = _cast(node.condition(), cond_type, BOOL_TYPE);
        node.set_condition(std::move(casted_condition));
    }

    node.then()->accept(*this);
}

Type TypeResolver::_resolve_type(ast::Node& operand, const std::optional<Type>& hint) {
    const ScopedValue type_restore(_current_type, std::nullopt);
    const ScopedValue hint_restore(_hint_type, hint);

    operand.accept(*this);

    if (!_current_type.has_value()) {
        throw utils::InternalError("Couldn't resolve the type of an expression");
    }

    return _current_type.value();
}

// https://en.cppreference.com/w/cpp/language/usual_arithmetic_conversions
Type TypeResolver::_arithmetic_conversion(const Type& left_type, const Type& right_type) {
    const auto* floating_left = std::get_if<Floating>(&left_type);
    const auto* floating_right = std::get_if<Floating>(&right_type);

    // Stage 4: If either operand is of a floating-point type, the following rules are applied:
    if (floating_left || floating_right) {
        // If both operands have the same type, no further conversion will be performed.
        if (left_type == right_type) {
            return left_type;
        }

        // Otherwise, if one of the operands is of a non-floating-point type, that operand is converted to the mid of
        // the other operand.
        if (floating_left && !floating_right) {
            return left_type;
        }
        if (floating_right && !floating_left) {
            return right_type;
        }

        // Otherwise, if the floating-point conversion ranks of the types of the operands are ordered but(since C++23)
        // not equal, then the operand of the mid with the lesser floating-point conversion rank is converted to the
        // mid of the other operand.
        if (floating_left->size() > floating_right->size()) {
            return left_type;
        }
        if (floating_right->size() > floating_left->size()) {
            return right_type;
        }
    }

    // Stage 5: Both operands are converted to a common op C.
    auto t1 = promote_to_integral(left_type);
    auto t2 = promote_to_integral(right_type);

    // Given the types T1 and T2 as the promoted op (under the rules of integral promotions) of the operands, the
    // following rules are applied to determine C:
    // s32 can represent every Arkoi integer type narrower than 32 bits, so
    // both signed and unsigned narrow integers promote to s32.
    if (t1.size() < Size::DWORD) {
        t1 = S32_TYPE;
    }
    if (t2.size() < Size::DWORD) {
        t2 = S32_TYPE;
    }

    // 1. If T1 and T2 are the same type, C is that op.
    if (t1 == t2) {
        return t1;
    }

    // 2. If T1 and T2 are both signed integer types or both unsigned integer types, C is the op of greater integer
    //    conversion rank.
    if (t1.sign() == t2.sign()) {
        if (t2.size() > t1.size()) {
            return t2;
        }
        return t1;
    }

    // 3. Otherwise, one mid between T1 and T2 is a signed integer mid S, the other type is an unsigned integer op U.
    //    Apply the following rules:
    const auto& signed_type = t1.sign() ? t1 : t2;
    const auto& unsigned_type = !t1.sign() ? t1 : t2;

    // 3.1. If the integer conversion rank of U is greater than or equal to the integer conversion rank of S, C is U.
    if (unsigned_type.size() >= signed_type.size()) {
        return unsigned_type;
    }

    // 3.2. Otherwise, if S can represent all the values of U, C is S.
    if (signed_type.max() >= unsigned_type.max()) {
        return signed_type;
    }

    // 3.3. Otherwise, C is the unsigned integer op corresponding to S.
    return Integral(signed_type.size(), false);
}

// https://en.cppreference.com/w/cpp/language/implicit_conversion
bool TypeResolver::_can_implicit_convert(const Type& from, const Type& destination) {
    return std::visit(
        match{
            // A prvalue of an integer mid or of unscoped enumeration op can be converted to any other integer mid.
            // If the conversion is listed under integral promotions, it is a promotion and not a conversion.
            [](const Integral&, const Integral&) { return true; },
            // A prvalue of integral, floating-point, unscoped enumeration, pointer, and pointer-to-member types can be
            // converted to a prvalue of mid bool.
            [](const Integral&, const Boolean&) { return true; },
            // A prvalue of an integer or unscoped enumeration mid can be converted to a prvalue of any
            // floating-point mid. The result is exact if possible.
            [](const Integral&, const Floating&) { return true; },
            // A prvalue of a floating-point mid can be converted to a prvalue of any other floating-point mid.
            // (until C++23)
            [](const Floating&, const Floating&) { return true; },
            // A prvalue of floating-point mid can be converted to a prvalue of any integer mid. The fractional part is
            // truncated, that is, the fractional part is discarded.
            [](const Floating&, const Integral&) { return true; },
            // A prvalue of integral, floating-point, unscoped enumeration, pointer, and pointer-to-member types can be
            // converted to a prvalue of mid bool.
            [](const Floating&, const Boolean&) { return true; },
            // If the source mid is bool, the value false is converted to zero, and the value true is converted to the
            // value one of the destination mid. (Note that if the destination mid is int, this is an integer
            // promotion, not an integer conversion.)
            [](const Boolean&, const Integral&) { return true; },
            // If the source mid is bool, the value false is converted to zero, and the value true is converted to one.
            [](const Boolean&, const Floating&) { return true; },
            [&](const auto&, const auto&) { return from == destination; },
        },
        from,
        destination);
}

bool TypeResolver::_check_conversion(const Type& from, const Type& to, const pretty_diagnostics::Span& span) {
    if (_can_implicit_convert(from, to)) {
        return true;
    }

    _diagnostics.report(reports::InvalidConversion{
        .from = {
            .value = from,
            .span = span,
        },
        .to = to,
    });

    return false;
}

std::unique_ptr<ast::Node> TypeResolver::_cast(std::unique_ptr<ast::Node>& node, const Type& from, const Type& to) {
    // The expression is kept as it is after an error, as the program is never compiled anyway
    if (!_check_conversion(from, to, node->span())) {
        return std::move(node);
    }

    const auto span = node->span();
    const pretty_diagnostics::Spanned<Type> spanned_to{
        .value = to,
        .span = span,
    };

    return std::make_unique<ast::Cast>(std::move(node), from, spanned_to, span);
}

bool TypeResolver::_check_operand(const Type& type, const pretty_diagnostics::Span& span) {
    if (type.is_arithmetic() || std::holds_alternative<Boolean>(type)) {
        return true;
    }

    _diagnostics.report(reports::InvalidOperand{
        .type = {
            .value = type,
            .span = span,
        },
    });

    return false;
}

bool TypeResolver::_requires_type_hint(ast::Node& node) {
    return node.visit(match{
        [](const ast::Immediate& immediate) { return immediate.kind() == ast::Immediate::Kind::Numeric; },
        [](const ast::Binary& binary) {
            if (binary.is_comparison() || binary.is_logical()) {
                return false;
            }

            return _requires_type_hint(*binary.left()) && _requires_type_hint(*binary.right());
        },
        [](const ast::Unary& unary) { return _requires_type_hint(*unary.expression()); },
        // Identifiers, calls, explicit casts, and boolean literals establish their own result type.
        [](const auto&) { return false; },
    });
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
