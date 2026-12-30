#include "arkoi_language/sem/type_resolver.hpp"

#include <array>
#include <format>
#include <memory>
#include <optional>
#include <utility>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/reports.hpp"
#include "arkoi_language/utils/utils.hpp"
#include "arkoi_language/sem/numeric_literal.hpp"

using namespace arkoi::sem;
using namespace arkoi;

// Until conditions are strict, two booleans are calculated as an integer, where false and true are 0 and 1
static constexpr Integral BOOLEAN_CALCULATION_TYPE = S32_TYPE;

// The type that is kept after an error if nothing better is expected, so the rest of the program is still checked
static constexpr Integral PLACEHOLDER_TYPE = S32_TYPE;

// The signed integers that integers with different signs can be compared as, from the smallest to the largest
static constexpr std::array LARGER_SIGNED_TYPES{ S16_TYPE, S32_TYPE, S64_TYPE };

// A written conversion can convert any number or boolean into another one, also if it loses a part of the value
static bool can_convert(const Type& from, const Type& to) {
    return from == to || (from.is_scalar() && to.is_scalar());
}

static std::unique_ptr<ast::Cast> make_cast(std::unique_ptr<ast::Node>& node, const Type& from, const Type& to) {
    const auto span = node->span();
    const pretty_diagnostics::Spanned<Type> spanned_to{
        .value = to,
        .span = span,
    };

    return std::make_unique<ast::Cast>(std::move(node), from, spanned_to, span);
}

// The operand type that can represent every value of the other one
static std::optional<Type> common_type(const Type& left, const Type& right) {
    if (right.holds_all_values_of(left)) {
        return right;
    }

    if (left.holds_all_values_of(right)) {
        return left;
    }

    return std::nullopt;
}

static std::optional<Type> arithmetic_type(const Type& left, const Type& right) {
    if (std::holds_alternative<Boolean>(left) && std::holds_alternative<Boolean>(right)) {
        return BOOLEAN_CALCULATION_TYPE;
    }

    return common_type(left, right);
}

static bool holds_both(const Type& type, const Type& left, const Type& right) {
    return type.holds_all_values_of(left) && type.holds_all_values_of(right);
}

static std::optional<Type> comparison_type(const Type& left, const Type& right) {
    if (auto type = common_type(left, right)) {
        return type;
    }

    // A floating-point number and an integer are compared as f64, which holds f32 and every integer up to 32 bits. A
    // 64-bit integer keeps its type, and is compared again as an integer if it rounds to the floating-point number.
    if (std::holds_alternative<Floating>(left) || std::holds_alternative<Floating>(right)) {
        return F64_TYPE;
    }

    // Integers with different signs are compared as the smallest signed integer that holds both (e.g. s64 for s32 and
    // u32)
    for (const auto& larger : LARGER_SIGNED_TYPES) {
        if (holds_both(larger, left, right)) {
            return larger;
        }
    }

    // Only a signed integer and a u64 are left, which no integer holds both of. They're compared as u64 after the sign
    // of the signed one is checked, as a negative value is smaller than every u64, and every other one fits into it.
    if (std::holds_alternative<Integral>(left) && std::holds_alternative<Integral>(right)) {
        return U64_TYPE;
    }

    return std::nullopt;
}

static bool has_floating_literal(ast::Node& node) {
    return node.visit(match{
        [](const ast::Immediate& immediate) { return immediate.kind() == ast::Immediate::Kind::Floating; },
        [](const ast::Binary& binary) {
            return has_floating_literal(*binary.left()) || has_floating_literal(*binary.right());
        },
        [](const ast::Unary& unary) { return has_floating_literal(*unary.expression()); },
        [](const auto&) { return false; },
    });
}

// A floating-point number doesn't take the type of an integer next to it, but keeps its default type f64
static std::optional<Type> hint_from_other_operand(ast::Node& operand, const Type& other) {
    if (std::holds_alternative<Integral>(other) && has_floating_literal(operand)) {
        return std::nullopt;
    }

    return other;
}

static bool is_literal_zero(ast::Node& node) {
    return node.visit(match{
        [](const ast::Immediate& immediate) {
            if (!immediate.is_numeric()) {
                return false;
            }

            // A literal that isn't valid is already reported, and isn't 0 either
            try {
                const auto parsed = parse_numeric(immediate);
                const auto* integer = std::get_if<ResolvedInteger>(&parsed);
                return integer && integer->magnitude == 0;
            } catch (const utils::SourceError&) {
                return false;
            }
        },
        [](const auto&) { return false; },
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
        case ast::Immediate::Kind::Integer:
        case ast::Immediate::Kind::Floating:
        case ast::Immediate::Kind::Character: return _visit_numeric(node);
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
    auto type = hint.value_or(PLACEHOLDER_TYPE);
    try {
        const auto parsed = parse_numeric(node);

        // The default type is the fallback whenever there is no usable type hint
        const auto resolved = hint.value_or(infer_default_numeric_type(parsed));

        if (fits_numeric_type(parsed, resolved)) {
            type = resolved;
        } else if (const auto larger = hint ? std::nullopt : smallest_integer_type(parsed)) {
            // The rest of the program is checked as if the suggested conversion were written
            type = *larger;
            _diagnostics.report(reports::NumericLiteralNeedsType{
                .literal = node.value().span().substr(),
                .type = *larger,
                .literal_span = node.value().span(),
            });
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
    auto& variable_symbol = std::get<Variable>(*node.name().symbol());
    node.type().value.visit(match{
        [&](const Type& type) {
            variable_symbol.set_type(type);

            const auto expr_type = _resolve_type(*node.expression(), type);
            if (expr_type != type) {
                node.set_expression(_cast(node.expression(), expr_type, type));
            }
        },
        [&](const ast::Auto&) { variable_symbol.set_type(_resolve_type(*node.expression(), std::nullopt)); },
    });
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
    switch (ast::Binary::category(node.op())) {
        case ast::Binary::OperatorCategory::Logical: return _visit_logical(node);
        case ast::Binary::OperatorCategory::Comparison: return _visit_comparison(node);
        case ast::Binary::OperatorCategory::Arithmetic: return _visit_arithmetic(node);
        case ast::Binary::OperatorCategory::Unknown: throw utils::InternalError("This operator has no category");
    }
}

void TypeResolver::_visit_logical(ast::Binary& node) {
    _resolve_boolean(node.left());
    _resolve_boolean(node.right());

    node.set_op_type(BOOL_TYPE);
    node.set_result_type(BOOL_TYPE);
    _current_type = BOOL_TYPE;
}

void TypeResolver::_visit_comparison(ast::Binary& node) {
    // The expected type of a comparison describes its boolean result, never its operands
    const auto type = _resolve_operands(node, std::nullopt, comparison_type).value_or(BOOL_TYPE);

    node.set_op_type(type);
    node.set_result_type(BOOL_TYPE);
    _current_type = BOOL_TYPE;
}

void TypeResolver::_visit_arithmetic(ast::Binary& node) {
    const auto type = _resolve_operands(node, _hint_type, arithmetic_type).value_or(_placeholder_type());

    // A literal decides this check while compiling, and the program only checks the divisors it calculates
    const auto is_division = node.op() == ast::Binary::Operator::Div;
    if (is_division && std::holds_alternative<Integral>(type) && is_literal_zero(*node.right())) {
        _diagnostics.report(reports::DivisionByZero{
            .divisor_span = node.right()->span(),
        });
    }

    if (node.is_wrapping() && std::holds_alternative<Floating>(type)) {
        _diagnostics.report(reports::FloatingWrapAround{
            .type = {
                .value = type,
                .span = node.span(),
            },
        });
    }

    node.set_op_type(type);
    node.set_result_type(type);
    _current_type = type;
}

void TypeResolver::visit(ast::Unary& node) {
    if (node.op() == ast::Unary::Operator::Not) {
        _resolve_boolean(node.expression());

        node.set_result_type(BOOL_TYPE);
        _current_type = BOOL_TYPE;
        return;
    }

    const auto expression_type = _resolve_type(*node.expression(), _hint_type);

    if (!_check_operand(expression_type, node.expression()->span())) {
        const auto placeholder = _placeholder_type();
        node.set_result_type(placeholder);
        _current_type = placeholder;
        return;
    }

    // The operand is calculated like with itself, so it keeps its type, and a boolean becomes an integer until
    // conditions are strict
    const auto result_type = arithmetic_type(expression_type, expression_type).value();
    if (node.op() == ast::Unary::Operator::Negate && !result_type.is_signed()) {
        // No signed integer holds every u64, so its written conversion to s64 is suggested, which stops
        // if it doesn't fit
        const auto converted = std::get<Integral>(result_type).smallest_signed_holder().value_or(S64_TYPE);
        _diagnostics.report(reports::UnsignedNegation{
            .type = {
                .value = result_type,
                .span = node.expression()->span(),
            },
            .converted = converted,
        });
    }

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

    // A written conversion can also lose a part of the value, unlike the ones that happen by themselves
    if (!can_convert(expr_type, to_type)) {
        _diagnostics.report(reports::InvalidConversion{
            .from = {
                .value = expr_type,
                .span = node.expression()->span(),
            },
            .to = to_type,
        });
    }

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
    _resolve_boolean(node.condition());

    node.branch()->accept(*this);

    if (node.next()) {
        node.next()->accept(*this);
    }
}

void TypeResolver::visit(ast::While& node) {
    _resolve_boolean(node.condition());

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

bool TypeResolver::_check_conversion(const Type& from, const Type& to, const pretty_diagnostics::Span& span) {
    if (to.holds_all_values_of(from)) {
        return true;
    }

    const pretty_diagnostics::Spanned<Type> spanned_from{
        .value = from,
        .span = span,
    };

    if (can_convert(from, to)) {
        _diagnostics.report(reports::LossyConversion{
            .from = spanned_from,
            .to = to,
        });
    } else {
        _diagnostics.report(reports::InvalidConversion{
            .from = spanned_from,
            .to = to,
        });
    }

    return false;
}

std::unique_ptr<ast::Node> TypeResolver::_cast(std::unique_ptr<ast::Node>& node, const Type& from, const Type& to) {
    // The expression is kept as it is after an error, as the program is never compiled anyway
    if (!_check_conversion(from, to, node->span())) {
        return std::move(node);
    }

    return make_cast(node, from, to);
}

Type TypeResolver::_placeholder_type() const {
    return _hint_type.value_or(PLACEHOLDER_TYPE);
}

bool TypeResolver::_check_operand(const Type& type, const pretty_diagnostics::Span& span) {
    if (type.is_scalar()) {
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

void TypeResolver::_resolve_boolean(std::unique_ptr<ast::Node>& node) {
    const auto type = _resolve_type(*node, BOOL_TYPE);
    if (type == Type(BOOL_TYPE)) {
        return;
    }

    // Until conditions are strict, every number is also a condition, which is false for zero
    if (type.is_arithmetic()) {
        node = make_cast(node, type, BOOL_TYPE);
        return;
    }

    node = _cast(node, type, BOOL_TYPE);
}

std::pair<Type, Type> TypeResolver::_resolve_operand_types(ast::Binary& node, const std::optional<Type>& hint) {
    const auto left_requires_hint = _requires_type_hint(*node.left());
    const auto right_requires_hint = _requires_type_hint(*node.right());

    // An operand that requires a hint is resolved after the other one and takes its type
    if (left_requires_hint && !right_requires_hint) {
        const auto right = _resolve_type(*node.right(), std::nullopt);
        return { _resolve_type(*node.left(), hint_from_other_operand(*node.left(), right)), right };
    }

    if (!left_requires_hint && right_requires_hint) {
        const auto left = _resolve_type(*node.left(), std::nullopt);
        return { left, _resolve_type(*node.right(), hint_from_other_operand(*node.right(), left)) };
    }

    return { _resolve_type(*node.left(), hint), _resolve_type(*node.right(), hint) };
}

std::optional<Type>
TypeResolver::_resolve_operands(ast::Binary& node, const std::optional<Type>& hint, const CommonType choose_type) {
    const auto [left, right] = _resolve_operand_types(node, hint);

    const auto valid_left = _check_operand(left, node.left()->span());
    const auto valid_right = _check_operand(right, node.right()->span());
    if (!valid_left || !valid_right) {
        return std::nullopt;
    }

    auto type = choose_type(left, right);
    if (!type) {
        // An integer next to a floating-point number is the operand that has to be converted
        const auto converts_left = std::holds_alternative<Integral>(left) && std::holds_alternative<Floating>(right);
        _diagnostics.report(reports::IncompatibleOperands{
            .left = {
                .value = left,
                .span = node.left()->span(),
            },
            .right = {
                .value = right,
                .span = node.right()->span(),
            },
            .converted = converts_left ? "left" : "right",
            .target = converts_left ? right : left,
        });
        return std::nullopt;
    }

    // An operand is only converted without loss. Only an operand of a comparison keeps its type if the type of the
    // comparison doesn't hold all its values, which the comparison then checks exactly.
    if (left != *type && type->holds_all_values_of(left)) {
        node.left() = _cast(node.left(), left, *type);
    }

    if (right != *type && type->holds_all_values_of(right)) {
        node.right() = _cast(node.right(), right, *type);
    }

    return type;
}

bool TypeResolver::_requires_type_hint(ast::Node& node) {
    return node.visit(match{
        [](const ast::Immediate& immediate) { return immediate.is_numeric(); },
        [](const ast::Binary& binary) {
            if (binary.is_comparison() || binary.is_logical()) {
                return false;
            }

            return _requires_type_hint(*binary.left()) && _requires_type_hint(*binary.right());
        },
        [](const ast::Unary& unary) {
            // Like and and or, not always results in a boolean
            if (unary.op() == ast::Unary::Operator::Not) {
                return false;
            }

            return _requires_type_hint(*unary.expression());
        },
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
