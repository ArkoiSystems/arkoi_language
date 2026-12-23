#include "arkoi_language/il/generator.hpp"

#include <cassert>
#include <format>
#include <limits>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/front/scanner.hpp"
#include "arkoi_language/sem/numeric_literal.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::il;
using namespace arkoi;

static constexpr sem::ResolvedInteger INTEGER_ZERO{
    .magnitude = 0,
    .base = sem::NumericBase::Decimal,
    .negative = false,
    .character = false,
};

static constexpr long double FLOATING_NEGATIVE_ZERO = -0.0L;

static int64_t signed_value(const sem::ResolvedInteger& value) {
    if (!value.negative) {
        return static_cast<int64_t>(value.magnitude);
    }

    if (value.magnitude == sem::S64_TYPE.max() + 1) {
        return std::numeric_limits<int64_t>::min();
    }

    return -static_cast<int64_t>(value.magnitude);
}

static Immediate make_integral_immediate(const sem::ResolvedInteger& value, const sem::Integral& type) {
    if (type.sign()) {
        const auto converted = signed_value(value);
        switch (type.size()) {
            case Size::BYTE: return static_cast<int32_t>(static_cast<int8_t>(converted));
            case Size::WORD: return static_cast<int32_t>(static_cast<int16_t>(converted));
            case Size::DWORD: return static_cast<int32_t>(converted);
            case Size::QWORD: return static_cast<int64_t>(converted);
        }
    } else {
        switch (type.size()) {
            case Size::BYTE: return static_cast<uint32_t>(static_cast<uint8_t>(value.magnitude));
            case Size::WORD: return static_cast<uint32_t>(static_cast<uint16_t>(value.magnitude));
            case Size::DWORD: return static_cast<uint32_t>(value.magnitude);
            case Size::QWORD: return static_cast<uint64_t>(value.magnitude);
        }
    }

    std::unreachable();
}

static Immediate make_floating_immediate(const long double value, const sem::Floating& type) {
    switch (type.size()) {
        case Size::DWORD: return static_cast<float>(value);
        case Size::QWORD: return static_cast<double>(value);
        default: throw utils::InternalError("Invalid floating-point literal type");
    }
}

Module Generator::generate() {
    visit(_program);
    return std::move(_module);
}

void Generator::visit(ast::Program& node) {
    for (const auto& item : node.statements()) {
        item->accept(*this);
    }
}

void Generator::visit(ast::Function& node) {
    // Resetting the variables for each function
    _temp_index = 0;
    _allocas.clear();

    auto& function_symbol = std::get<sem::Function>(*node.signature().name().symbol());

    std::vector<Variable> parameters;
    for (const auto& parameter : function_symbol.parameters()) {
        parameters.emplace_back(parameter->name().span().substr(), parameter->type());
    }

    const auto entry_label = _make_label_symbol();
    const auto exit_label = _make_label_symbol();

    auto& function = _module.emplace_back(function_symbol.name().span().substr(),
                                          parameters,
                                          function_symbol.return_type(),
                                          function_symbol.convention(),
                                          entry_label,
                                          exit_label);
    _current_function = &function;

    _current_block = function.entry();

    const auto return_temp = _make_memory(node.signature().type().value);
    _current_block->emplace_back<Alloca>(return_temp, std::nullopt);
    _return_temp = return_temp;

    for (auto& parameter : node.signature().parameters()) {
        auto alloca_temp = _make_memory(parameter.type().value);
        _allocas.emplace(parameter.name().symbol(), alloca_temp);
        _current_block->emplace_back<Alloca>(alloca_temp, std::nullopt);
    }

    for (auto& parameter : node.signature().parameters()) {
        const auto destination = _allocas.at(parameter.name().symbol());
        auto source = Variable(parameter.name().value().span().substr(), parameter.type().value);
        _current_block->emplace_back<Store>(destination, source, std::nullopt);
    }

    node.block()->accept(*this);

    // Whether this place can really be reached is decided later by the `opt::ReturnChecker`.
    if (!_is_terminated()) {
        _current_block->emplace_back<Unreachable>(node.signature().type().span);
    }

    _current_block = _current_function->exit();

    auto result_temp = _make_temporary(node.signature().type().value);
    _current_block->emplace_back<Load>(result_temp, return_temp, std::nullopt);
    _current_block->emplace_back<Return>(result_temp, std::nullopt);
}

void Generator::visit(ast::Block& node) {
    for (const auto& statement : node.statements()) {
        statement->accept(*this);

        // The remaining statements can't be reached once the block has ended (e.g. after a return statement).
        if (_is_terminated()) {
            break;
        }
    }
}

void Generator::visit(ast::Immediate& node) {
    switch (node.kind()) {
        case ast::Immediate::Kind::Numeric: return _visit_numeric(node);
        case ast::Immediate::Kind::Boolean: return _visit_boolean(node);
        case ast::Immediate::Kind::Text: return _visit_text(node);
    }
}

void Generator::_visit_numeric(const ast::Immediate& node) {
    const auto parsed = sem::parse_numeric(node);
    const auto immediate = parsed.visit(match{
        [&](const sem::ResolvedInteger& value) -> Immediate {
            return node.type().visit(match{
                [&](const sem::Integral& type) { return make_integral_immediate(value, type); },
                [&](const sem::Floating& type) {
                    const auto converted = value.negative ? -static_cast<long double>(value.magnitude)
                                                          : static_cast<long double>(value.magnitude);
                    return make_floating_immediate(converted, type);
                },
                [](const auto&) -> Immediate {
                    throw utils::InternalError("Numeric literal resolved to a type that isn't a number");
                },
            });
        },
        [&](const sem::ResolvedFloating& value) -> Immediate {
            return node.type().visit(match{
                [&](const sem::Floating& type) { return make_floating_immediate(value.value, type); },
                [](const auto&) -> Immediate {
                    throw utils::InternalError("Floating-point literal resolved to a non-floating type");
                },
            });
        },
    });

    auto temp = _make_temporary(node.type());
    _current_block->emplace_back<Assign>(temp, immediate, node.span());
    _current_operand = temp;
}

void Generator::_visit_boolean(const ast::Immediate& node) {
    auto temp = _make_temporary(node.type());
    auto immediate = (node.value().type() == front::Token::Type::True);
    _current_block->emplace_back<Assign>(temp, immediate, node.span());
    _current_operand = temp;
}

void Generator::_visit_text(const ast::Immediate& node) {
    auto temp = _make_temporary(node.type());
    _current_block->emplace_back<Text>(temp, front::Scanner::unescape_text(node.value().span().substr()), node.span());
    _current_operand = temp;
}

void Generator::visit(ast::Variable& node) {
    auto temp = _make_memory(node.type().value);
    _allocas.emplace(node.name().symbol(), temp);
    _current_block->emplace_back<Alloca>(temp, node.span());

    const auto expression = _generate_operand(*node.expression());
    _current_block->emplace_back<Store>(temp, expression, node.span());
}

void Generator::visit(ast::Return& node) {
    const auto expression = _generate_operand(*node.expression());

    // Populate the current basic block with instructions
    _current_block->emplace_back<Store>(_return_temp.value(), expression, node.span());

    // Connect the current basic block with the function end basic block
    _connect(_current_function->exit(), node.span());
}

void Generator::visit(ast::Identifier& node) {
    if (node.kind() != ast::Identifier::Kind::Variable) {
        throw utils::InternalError("This kind of identifier is not yet implemented");
    }

    // TODO(timo): In the future there will be local/global and parameter variables,
    //             thus they need to be searched in such order: local, parameter, global.
    //             For now only parameter variables exist.
    const auto& variable = std::get<sem::Variable>(*node.symbol());

    const auto alloca_temp = _allocas.at(node.symbol());

    auto temp = _make_temporary(variable.type());
    _current_block->emplace_back<Load>(temp, alloca_temp, node.span());
    _current_operand = temp;
}

void Generator::visit(ast::Binary& node) {
    if (node.op() == ast::Binary::Operator::And) {
        return _visit_and(node);
    }

    if (node.op() == ast::Binary::Operator::Or) {
        return _visit_or(node);
    }

    const auto left = _generate_operand(*node.left());
    const auto right = _generate_operand(*node.right());

    const auto type = Binary::node_to_instruction(node.op());

    auto temp = _make_temporary(node.result_type());
    _current_block->emplace_back<Binary>(temp, left, type, right, node.op_type(), node.span());
    _current_operand = temp;
}

void Generator::_visit_and(ast::Binary& node) {
    auto result = _make_memory(sem::BOOL_TYPE);

    const auto true_label = _make_label_symbol();
    auto* true_block = _current_function->emplace_back(true_label);

    const auto right_label = _make_label_symbol();
    auto* right_block = _current_function->emplace_back(right_label);

    const auto merge_label = _make_label_symbol();
    auto* merge_block = _current_function->emplace_back(merge_label);

    { // Current entry block
        _current_block->emplace_back<Alloca>(result, node.span());
        _current_block->emplace_back<Store>(result, false, node.span());

        const auto left = _generate_operand(*node.left());

        _current_block->emplace_back<If>(left, merge_label, right_label, node.span());
        _current_block->set_branch(right_block);
        _current_block->set_next(merge_block);
    }

    { // Right eval block if the condition is true.
        _current_block = right_block;

        const auto right = _generate_operand(*node.right());

        _current_block->emplace_back<If>(right, merge_label, true_label, node.span());
        _current_block->set_branch(true_block);
        _current_block->set_next(merge_block);
    }

    { // This block will set the result to true.
        _current_block = true_block;
        _current_block->emplace_back<Store>(result, true, node.span());
        _connect(merge_block, node.span());
    }

    { // Block where the control flow merges
        _current_block = merge_block;

        auto temp = _make_temporary(result.type());
        _current_block->emplace_back<Load>(temp, result, node.span());
        _current_operand = temp;
    }
}

void Generator::_visit_or(ast::Binary& node) {
    auto result = _make_memory(sem::BOOL_TYPE);

    const auto true_label = _make_label_symbol();
    auto* true_block = _current_function->emplace_back(true_label);

    const auto right_label = _make_label_symbol();
    auto* right_block = _current_function->emplace_back(right_label);

    const auto merge_label = _make_label_symbol();
    auto* merge_block = _current_function->emplace_back(merge_label);

    { // Current entry block
        _current_block->emplace_back<Alloca>(result, node.span());
        _current_block->emplace_back<Store>(result, false, node.span());

        const auto left = _generate_operand(*node.left());

        _current_block->emplace_back<If>(left, right_label, true_label, node.span());
        _current_block->set_branch(true_block);
        _current_block->set_next(right_block);
    }

    { // Right eval block if the condition is true.
        _current_block = right_block;

        const auto right = _generate_operand(*node.right());

        _current_block->emplace_back<If>(right, merge_label, true_label, node.span());
        _current_block->set_branch(true_block);
        _current_block->set_next(merge_block);
    }

    { // This block will set the result to true.
        _current_block = true_block;
        _current_block->emplace_back<Store>(result, true, node.span());
        _connect(merge_block, node.span());
    }

    { // Block where the control flow merges
        _current_block = merge_block;

        auto temp = _make_temporary(result.type());
        _current_block->emplace_back<Load>(temp, result, node.span());
        _current_operand = temp;
    }
}

void Generator::visit(ast::Unary& node) {
    const auto expression = _generate_operand(*node.expression());
    const auto& type = node.result_type();

    switch (node.op()) {
        // The plus only converts a boolean to an integer, which the type resolver already did with a cast.
        case ast::Unary::Operator::Plus: {
            _current_operand = expression;
            break;
        }

        // There is no not instruction, thus it is generated as a comparison with false (e.g. x == false).
        case ast::Unary::Operator::Not: {
            auto temp = _make_temporary(type);
            _current_block->emplace_back<Binary>(temp, expression, Binary::Operator::Equal, false, type, node.span());
            _current_operand = temp;
            break;
        }

        // There is no negation instruction, thus it is generated as a subtraction from zero (e.g. 0 - x).
        case ast::Unary::Operator::Negate: {
            const auto zero = type.visit(match{
                [](const sem::Integral& integral) -> Immediate {
                    return make_integral_immediate(INTEGER_ZERO, integral);
                },
                [](const sem::Floating& floating) -> Immediate {
                    return make_floating_immediate(FLOATING_NEGATIVE_ZERO, floating);
                },
                [](const auto&) -> Immediate {
                    throw utils::InternalError("Negation resolved to a type that isn't a number");
                },
            });

            auto temp = _make_temporary(type);
            _current_block->emplace_back<Binary>(temp, zero, Binary::Operator::Sub, expression, type, node.span());
            _current_operand = temp;
            break;
        }
    }
}

void Generator::visit(ast::Cast& node) {
    const auto expression = _generate_operand(*node.expression());

    auto temp = _make_temporary(node.to().value);
    _current_block->emplace_back<Cast>(temp, expression, node.from(), node.span());
    _current_operand = temp;
}

void Generator::visit(ast::Assign& node) {
    const auto expression = _generate_operand(*node.expression());

    const auto temp = _allocas.at(node.name().symbol());
    _current_block->emplace_back<Store>(temp, expression, node.span());
}

void Generator::visit(ast::Call& node) {
    const auto& function = std::get<sem::Function>(*node.name().symbol());

    std::vector<Operand> expressions;
    expressions.reserve(node.arguments().size());

    std::vector<Operand> arguments;
    arguments.reserve(node.arguments().size());

    for (const auto& argument : node.arguments()) {
        expressions.push_back(_generate_operand(*argument));
    }

    for (size_t index = 0; index < expressions.size(); index++) {
        const auto& parameter = function.parameters()[index];

        auto temp = _make_temporary(parameter->type());
        _current_block->emplace_back<Argument>(temp, expressions[index], node.span());
        arguments.emplace_back(temp);
    }

    auto temp = _make_temporary(function.return_type());
    _current_block->emplace_back<Call>(temp,
                                       function.name().span().substr(),
                                       std::move(arguments),
                                       function.convention(),
                                       node.span());
    _current_operand = temp;
}

void Generator::visit(ast::If& node) {
    const auto branch_label = _make_label_symbol();
    auto* branch_block = _current_function->emplace_back(branch_label);

    const auto next_label = _make_label_symbol();
    auto* next_block = _current_function->emplace_back(next_label);

    const auto after_label = _make_label_symbol();
    auto* after_block = _current_function->emplace_back(after_label);

    { // Entrance block
        const auto condition = _generate_operand(*node.condition());

        _current_block->emplace_back<If>(condition, next_label, branch_label, node.condition()->span());

        _current_block->set_next(next_block);
        _current_block->set_branch(branch_block);
    }

    { // Branch block
        _current_block = branch_block;

        node.branch()->accept(*this);

        _connect(after_block);
    }

    { // Next block
        _current_block = next_block;

        if (node.next()) {
            node.next()->accept(*this);
        }

        _connect(after_block);
    }

    // If both sides have already ended (e.g. with a return), the after block is never reached and thus removed. The
    // current block then stays terminated, so that no further statements are generated.
    if (after_block->predecessors().empty()) {
        [[maybe_unused]] const auto removed = _current_function->remove(after_block);
        assert(removed);
        return;
    }

    _current_block = after_block;
}

void Generator::visit(ast::While& node) {
    const auto condition_label = _make_label_symbol();
    auto* condition_block = _current_function->emplace_back(condition_label);

    const auto loop_label = _make_label_symbol();
    auto* loop_block = _current_function->emplace_back(loop_label);

    const auto after_label = _make_label_symbol();
    auto* after_block = _current_function->emplace_back(after_label);

    { // Entrance block
        _connect(condition_block);

        _current_block = condition_block;

        const auto condition = _generate_operand(*node.condition());

        _current_block->emplace_back<If>(condition, after_label, loop_label, node.condition()->span());

        _current_block->set_next(after_block);
        _current_block->set_branch(loop_block);
    }

    { // Then block
        _current_block = loop_block;

        node.then()->accept(*this);

        _connect(condition_block);
    }

    _current_block = after_block;
}

bool Generator::_is_terminated() const {
    const auto& instructions = _current_block->instructions();
    return !instructions.empty() && std::holds_alternative<Goto>(instructions.back());
}

void Generator::_connect(BasicBlock* target, const std::optional<pretty_diagnostics::Span>& span) {
    if (_is_terminated()) {
        return;
    }

    _current_block->emplace_back<Goto>(target->label(), span);
    _current_block->set_next(target);
}

Operand Generator::_generate_operand(ast::Node& node) {
    const ScopedValue operand_restore(_current_operand, std::nullopt);

    node.accept(*this);

    if (!_current_operand.has_value()) {
        throw utils::InternalError("Expression visitor did not produce an operand");
    }

    return _current_operand.value();
}

std::string Generator::_make_label_symbol() {
    return std::format("L{}", _label_index++);
}

Variable Generator::_make_temporary(const sem::Type& type) {
    return { std::format("{:02}", ++_temp_index), type };
}

Memory Generator::_make_memory(const sem::Type& type) {
    return { std::format("{:02}", ++_temp_index), type };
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
