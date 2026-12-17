#include "arkoi_language/il/generator.hpp"

#include <cassert>
#include <limits>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/sem/numeric_literal.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::il;
using namespace arkoi;

static constexpr sem::ResolvedInteger INTEGER_ZERO{
    .magnitude = 0,
    .base = sem::NumericBase::Decimal,
    .negative = false,
    .character = false,
};

// Subtracting from -0.0 negates every float, as 0.0 - 0.0 would result in 0.0 instead of -0.0.
static constexpr long double FLOATING_NEGATIVE_ZERO = -0.0L;

namespace {
int64_t signed_value(const sem::ResolvedInteger& value) {
    if (!value.negative) {
        return static_cast<int64_t>(value.magnitude);
    }

    if (value.magnitude == (uint64_t{ 1 } << 63)) {
        return std::numeric_limits<int64_t>::min();
    }

    return -static_cast<int64_t>(value.magnitude);
}

Immediate make_integral_immediate(const sem::ResolvedInteger& value, const sem::Integral& type) {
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

Immediate make_floating_immediate(const long double value, const sem::Floating& type) {
    switch (type.size()) {
        case Size::DWORD: return static_cast<float>(value);
        case Size::QWORD: return static_cast<double>(value);
        default: throw std::logic_error("Invalid floating-point literal type.");
    }
}
} // namespace

void Generator::visit(ast::Program& node) {
    for (const auto& item : node.statements()) {
        item->accept(*this);
    }
}

void Generator::visit(ast::Function& node) {
    // Resetting the variables for each function
    _temp_index = 0;
    _allocas.clear();

    auto& function_symbol = std::get<sem::Function>(*node.name().symbol());

    std::vector<Variable> parameters;
    for (auto& parameter : function_symbol.parameters()) {
        parameters.emplace_back(parameter->name().span().substr(), parameter->type());
    }

    auto entry_label = _make_label_symbol();
    auto exit_label = _make_label_symbol();

    auto& function = _module.emplace_back(
        function_symbol.name().span().substr(),
        parameters,
        function_symbol.return_type(),
        entry_label,
        exit_label
    );
    _current_function = &function;

    _current_block = function.entry();

    auto return_temp = _make_memory(node.type());
    _current_block->emplace_back<Alloca>(return_temp, std::nullopt);
    _return_temp = return_temp;

    for (auto& parameter : node.parameters()) {
        auto alloca_temp = _make_memory(parameter.type());
        _allocas.emplace(parameter.name().symbol(), alloca_temp);
        _current_block->emplace_back<Alloca>(alloca_temp, std::nullopt);
    }

    for (auto& parameter : node.parameters()) {
        auto destination = _allocas.at(parameter.name().symbol());
        auto source = Variable(parameter.name().value().span().substr(), parameter.type());
        _current_block->emplace_back<Store>(destination, source, std::nullopt);
    }

    node.block()->accept(*this);

    // Connect the last current block of this function with the end basic block
    _current_block->set_next(_current_function->exit());

    _current_block = _current_function->exit();

    auto result_temp = _make_temporary(node.type());
    _current_block->emplace_back<Load>(result_temp, return_temp, std::nullopt);
    _current_block->emplace_back<Return>(result_temp, std::nullopt);
}

void Generator::visit(ast::Block& node) {
    for (const auto& statement : node.statements()) {
        statement->accept(*this);

        // Stop generating instructions for the block after a return statement.
        const auto* _return = dynamic_cast<ast::Return*>(statement.get());
        if (_return) break;
    }

    // There should never be blocks that can be empty at any time. This would break dataflow analysis and other stuff.
    // Thus, the generator enforces this requirement.
    assert(!_current_block->instructions().empty());
}

void Generator::visit(ast::Immediate& node) {
    switch (node.kind()) {
        case ast::Immediate::Kind::Numeric: return visit_numeric(node);
        case ast::Immediate::Kind::Boolean: return visit_boolean(node);
    }
}

void Generator::visit_numeric(const ast::Immediate& node) {
    const auto parsed = sem::parse_numeric(node);
    const auto immediate = std::visit(
        match{
            [&](const sem::ResolvedInteger& value) -> Immediate {
                return std::visit(
                    match{
                        [&](const sem::Integral& type) {
                            return make_integral_immediate(value, type);
                        },
                        [&](const sem::Floating& type) {
                            const auto converted = value.negative
                                ? -static_cast<long double>(value.magnitude)
                                : static_cast<long double>(value.magnitude);
                            return make_floating_immediate(converted, type);
                        },
                        [](const sem::Boolean&) -> Immediate {
                            throw std::logic_error("Numeric literal resolved to a boolean type.");
                        },
                    },
                    node.type()
                );
            },
            [&](const sem::ResolvedFloating& value) -> Immediate {
                return std::visit(
                    match{
                        [&](const sem::Floating& type) {
                            return make_floating_immediate(value.value, type);
                        },
                        [](const auto&) -> Immediate {
                            throw std::logic_error("Floating-point literal resolved to a non-floating type.");
                        },
                    },
                    node.type()
                );
            },
        },
        parsed
    );

    auto temp = _make_temporary(node.type());
    _current_block->emplace_back<Assign>(temp, immediate, node.span());
    _current_operand = temp;
}

void Generator::visit_boolean(const ast::Immediate& node) {
    auto temp = _make_temporary(node.type());
    auto immediate = (node.value().type() == front::Token::Type::True);
    _current_block->emplace_back<Assign>(temp, immediate, node.span());
    _current_operand = temp;
}

void Generator::visit(ast::Variable& node) {
    auto temp = _make_memory(node.type());
    _allocas.emplace(node.name().symbol(), temp);
    _current_block->emplace_back<Alloca>(temp, node.span());

    const auto expression = _generate_operand(*node.expression());
    _current_block->emplace_back<Store>(temp, expression, node.span());
}

void Generator::visit(ast::Return& node) {
    const auto expression = _generate_operand(*node.expression());

    // Populate the current basic block with instructions
    _current_block->emplace_back<Store>(*_return_temp, expression, node.span());
    _current_block->emplace_back<Goto>(_current_function->exit()->label(), node.span());

    // Connect the current basic block with the function end basic block
    _current_block->set_next(_current_function->exit());
}

void Generator::visit(ast::Identifier& node) {
    if (node.kind() != ast::Identifier::Kind::Variable) {
        throw std::runtime_error("This kind of identifier is not yet implemented.");
    }

    // TODO(timo): In the future there will be local/global and parameter variables,
    //             thus they need to be searched in such order: local, parameter, global.
    //             For now only parameter variables exist.
    const auto& variable = std::get<sem::Variable>(*node.symbol());

    auto alloca_temp = _allocas.at(node.symbol());
    
    auto temp = _make_temporary(variable.type());
    _current_block->emplace_back<Load>(temp, alloca_temp, node.span());
    _current_operand = temp;
}

void Generator::visit(ast::Binary& node) {
    if (node.op() == ast::Binary::Operator::And) {
        return visit_and(node);
    }

    if (node.op() == ast::Binary::Operator::Or) {
        return visit_or(node);
    }

    const auto left = _generate_operand(*node.left());
    const auto right = _generate_operand(*node.right());

    auto type = Binary::node_to_instruction(node.op());

    auto temp = _make_temporary(node.result_type());
    _current_block->emplace_back<Binary>(temp, left, type, right, node.op_type(), node.span());
    _current_operand = temp;
}

void Generator::visit_and(ast::Binary& node) {
    auto result = _make_memory(sem::BOOL_TYPE);

    auto true_label = _make_label_symbol();
    auto* true_block = _current_function->emplace_back(true_label);

    auto right_label = _make_label_symbol();
    auto* right_block = _current_function->emplace_back(right_label);

    auto merge_label = _make_label_symbol();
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
        _current_block->emplace_back<Goto>(merge_label, node.span());
        _current_block->set_next(merge_block);
    }

    { // Block where the control flow merges
        _current_block = merge_block;

        auto temp = _make_temporary(result.type());
        _current_block->emplace_back<Load>(temp, result, node.span());
        _current_operand = temp;
    }
}

void Generator::visit_or(ast::Binary& node) {
    auto result = _make_memory(sem::BOOL_TYPE);

    auto true_label = _make_label_symbol();
    auto* true_block = _current_function->emplace_back(true_label);

    auto right_label = _make_label_symbol();
    auto* right_block = _current_function->emplace_back(right_label);

    auto merge_label = _make_label_symbol();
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
        _current_block->emplace_back<Goto>(merge_label, node.span());
        _current_block->set_next(merge_block);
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

    // The plus only promotes its operand, which the type resolver already did with a cast.
    if (node.op() == ast::Unary::Operator::Plus) {
        _current_operand = expression;
        return;
    }

    // There is no negation instruction, thus it is generated as a subtraction from zero (e.g. 0 - x).
    const auto zero = std::visit(
        match{
            [](const sem::Integral& integral) -> Immediate {
                return make_integral_immediate(INTEGER_ZERO, integral);
            },
            [](const sem::Floating& floating) -> Immediate {
                return make_floating_immediate(FLOATING_NEGATIVE_ZERO, floating);
            },
            [](const sem::Boolean&) -> Immediate {
                throw std::logic_error("Negation resolved to a boolean type.");
            },
        },
        type
    );

    auto temp = _make_temporary(type);
    _current_block->emplace_back<Binary>(temp, zero, Binary::Operator::Sub, expression, type, node.span());
    _current_operand = temp;
}

void Generator::visit(ast::Cast& node) {
    const auto expression = _generate_operand(*node.expression());

    auto temp = _make_temporary(node.to());
    _current_block->emplace_back<Cast>(temp, expression, node.from(), node.span());
    _current_operand = temp;
}

void Generator::visit(ast::Assign& node) {
    const auto expression = _generate_operand(*node.expression());

    auto temp = _allocas.at(node.name().symbol());
    _current_block->emplace_back<Store>(temp, expression, node.span());
}

void Generator::visit(ast::Call& node) {
    const auto& function = std::get<sem::Function>(*node.name().symbol());

    // All arguments are evaluated before the first one is passed, as evaluating them can contain other calls or create
    // new blocks. Thus, the argument instructions always directly precede their own call.
    std::vector<Operand> expressions;
    expressions.reserve(node.arguments().size());
    for (const auto& argument : node.arguments()) {
        expressions.push_back(_generate_operand(*argument));
    }

    std::vector<Operand> arguments;
    arguments.reserve(expressions.size());
    for (size_t index = 0; index < expressions.size(); index++) {
        const auto& parameter = function.parameters()[index];

        auto temp = _make_temporary(parameter->type());
        _current_block->emplace_back<Argument>(temp, expressions[index], node.span());
        arguments.emplace_back(temp);
    }

    auto temp = _make_temporary(function.return_type());
    _current_block->emplace_back<Call>(temp, function.name().span().substr(), std::move(arguments), node.span());
    _current_operand = temp;
}

void Generator::visit(ast::If& node) {
    auto branch_label = _make_label_symbol();
    auto* branch_block = _current_function->emplace_back(branch_label);

    auto next_label = _make_label_symbol();
    auto* next_block = _current_function->emplace_back(next_label);

    auto after_label = _make_label_symbol();
    auto* after_block = _current_function->emplace_back(after_label);

    { // Entrance block
        const auto condition = _generate_operand(*node.condition());

        _current_block->emplace_back<If>(condition, next_label, branch_label, node.condition()->span());

        _current_block->set_next(next_block);
        _current_block->set_branch(branch_block);
    }

    bool branch_already_connected = false;
    { // Branch block
        _current_block = branch_block;

        node.branch()->accept(*this);

        if (!_current_block->instructions().empty()) {
            const auto& last_instruction = _current_block->instructions().back();
            if (std::holds_alternative<Goto>(last_instruction)) branch_already_connected = true;
        }

        if (!branch_already_connected) {
            _current_block->emplace_back<Goto>(after_label, std::nullopt);
            _current_block->set_next(after_block);
        }
    }

    bool next_already_connected = false;
    { // Next block
        _current_block = next_block;

        if (node.next()) node.next()->accept(*this);

        if (!_current_block->instructions().empty()) {
            const auto& last_instruction = _current_block->instructions().back();
            if (std::holds_alternative<Goto>(last_instruction)) next_already_connected = true;
        }

        if (!next_already_connected) {
            _current_block->emplace_back<Goto>(after_label, std::nullopt);
            _current_block->set_next(after_block);
        }
    }

    if (!next_already_connected || !branch_already_connected) { // After block
        _current_block = after_block;
    }
}

void Generator::visit(ast::While& node) {
    auto condition_label = _make_label_symbol();
    auto* condition_block = _current_function->emplace_back(condition_label);

    auto loop_label = _make_label_symbol();
    auto* loop_block = _current_function->emplace_back(loop_label);

    auto after_label = _make_label_symbol();
    auto* after_block = _current_function->emplace_back(after_label);

    { // Entrance block
        _current_block->set_next(condition_block);
        _current_block = condition_block;

        const auto condition = _generate_operand(*node.condition());

        _current_block->emplace_back<If>(condition, after_label, loop_label, node.condition()->span());

        _current_block->set_next(after_block);
        _current_block->set_branch(loop_block);
    }

    { // Then block
        _current_block = loop_block;

        node.then()->accept(*this);

        _current_block->emplace_back<Goto>(condition_label, std::nullopt);
        _current_block->set_next(condition_block);
    }

    _current_block = after_block;
}

Operand Generator::_generate_operand(ast::Node& node) {
    ScopedValue operand_restore(_current_operand, std::nullopt);

    node.accept(*this);

    if (!_current_operand.has_value()) {
        throw std::logic_error("Expression visitor did not produce an operand.");
    }

    return _current_operand.value();
}

std::string Generator::_make_label_symbol() {
    return "L" + to_string(_label_index++);
}

Variable Generator::_make_temporary(const sem::Type& type) {
    std::ostringstream oss;
    oss << std::setw(2) << std::setfill('0') << ++_temp_index;
    return { oss.str(), type };
}

Memory Generator::_make_memory(const sem::Type& type) {
    std::ostringstream oss;
    oss << std::setw(2) << std::setfill('0') << ++_temp_index;
    return { oss.str(), type };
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
