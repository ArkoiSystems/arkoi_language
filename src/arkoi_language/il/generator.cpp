#include "arkoi_language/il/generator.hpp"

#include <cassert>
#include <cmath>
#include <format>
#include <limits>
#include <optional>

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
static constexpr int64_t INTEGER_MINUS_ONE = -1;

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

// Every bound is the smallest or largest value of a type other than u64, so it fits into an int64_t
static Immediate make_integral_bound(const int64_t value, const sem::Integral& type) {
    return make_integral_immediate(
        {
            .magnitude = value < 0 ? 0 - static_cast<uint64_t>(value) : static_cast<uint64_t>(value),
            .base = sem::NumericBase::Decimal,
            .negative = value < 0,
            .character = false,
        },
        type);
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
        case ast::Immediate::Kind::Integer:
        case ast::Immediate::Kind::Floating:
        case ast::Immediate::Kind::Character: return _visit_numeric(node);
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
    const auto& variable = std::get<sem::Variable>(*node.name().symbol());
    auto temp = _make_memory(variable.type());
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

    // Only an operand of a comparison keeps its type if the type of the comparison doesn't hold all its values
    if (node.is_comparison() && (left.type() != node.op_type() || right.type() != node.op_type())) {
        return _visit_exact_comparison(left, right, node);
    }

    const auto type = Binary::node_to_instruction(node.op());
    if (type == Binary::Operator::Div) {
        _check_division(left, right, node.op_type(), node.span());
    }

    auto temp = _make_temporary(node.result_type());
    const auto& calculation =
        std::get<Binary>(_current_block->emplace_back<Binary>(temp, left, type, right, node.op_type(), node.span()));
    if (calculation.can_overflow() && !node.is_wrapping()) {
        _check_overflow(temp, result_name(type), node.span());
    }

    _current_operand = temp;
}

void Generator::_visit_exact_comparison(Operand left, Operand right, const ast::Binary& node) {
    auto op = Binary::node_to_instruction(node.op());

    // The operand that keeps its type is moved to the left, which mirrors the comparison (e.g. u < s becomes s > u)
    if (left.type() == node.op_type()) {
        std::swap(left, right);
        op = mirror(op);
    }

    const auto& span = node.span();
    const auto result = _make_memory(sem::BOOL_TYPE);
    _current_block->emplace_back<Alloca>(result, span);

    auto* merge_block = _current_function->emplace_back(_make_label_symbol());
    if (std::holds_alternative<sem::Floating>(node.op_type())) {
        _compare_integer_with_float(left, right, op, result, merge_block, span);
    } else {
        _compare_signed_with_u64(left, right, op, result, merge_block, span);
    }

    // Block where the control flow merges
    _current_block = merge_block;

    auto temp = _make_temporary(result.type());
    _current_block->emplace_back<Load>(temp, result, span);
    _current_operand = temp;
}

void Generator::_compare_signed_with_u64(const Operand& value,
                                         const Operand& other,
                                         const Binary::Operator op,
                                         const Memory& result,
                                         BasicBlock* merge,
                                         const pretty_diagnostics::Span& span) {
    auto* negative_block = _current_function->emplace_back(_make_label_symbol());
    auto* compare_block = _current_function->emplace_back(_make_label_symbol());

    { // Current block, which checks the sign
        const auto type = value.type();
        const auto zero = make_integral_immediate(INTEGER_ZERO, std::get<sem::Integral>(type));

        auto negative = _make_temporary(sem::BOOL_TYPE);
        _current_block->emplace_back<Binary>(negative, value, Binary::Operator::LessThan, zero, type, span);

        _current_block->emplace_back<If>(negative, compare_block->label(), negative_block->label(), span);
        _current_block->set_branch(negative_block);
        _current_block->set_next(compare_block);
    }

    { // A negative value is smaller than every u64
        _current_block = negative_block;
        _current_block->emplace_back<Store>(result, holds_if_less(op), span);
        _connect(merge, span);
    }

    { // Every other value fits into a u64 as it is
        _current_block = compare_block;

        auto converted = _make_temporary(other.type());
        _current_block->emplace_back<Cast>(converted, value, value.type(), span);

        auto answer = _make_temporary(sem::BOOL_TYPE);
        _current_block->emplace_back<Binary>(answer, converted, op, other, other.type(), span);
        _current_block->emplace_back<Store>(result, answer, span);
        _connect(merge, span);
    }
}

void Generator::_compare_integer_with_float(const Operand& integer,
                                            const Operand& number,
                                            const Binary::Operator op,
                                            const Memory& result,
                                            BasicBlock* merge,
                                            const pretty_diagnostics::Span& span) {
    const auto integer_type = integer.type();
    const auto float_type = number.type();

    auto* rounded_block = _current_function->emplace_back(_make_label_symbol());
    auto* exact_block = _current_function->emplace_back(_make_label_symbol());
    auto* limit_block = _current_function->emplace_back(_make_label_symbol());
    auto* integer_block = _current_function->emplace_back(_make_label_symbol());

    auto rounded = _make_temporary(float_type);
    { // Current block, which rounds the integer to the floating-point number
        _current_block->emplace_back<Cast>(rounded, integer, integer_type, span);

        auto same = _make_temporary(sem::BOOL_TYPE);
        _current_block->emplace_back<Binary>(same, rounded, Binary::Operator::Equal, number, float_type, span);

        _current_block->emplace_back<If>(same, rounded_block->label(), exact_block->label(), span);
        _current_block->set_branch(exact_block);
        _current_block->set_next(rounded_block);
    }

    { // Rounding keeps the order, so a rounded integer that differs from the number already gives the answer
        _current_block = rounded_block;

        auto answer = _make_temporary(sem::BOOL_TYPE);
        _current_block->emplace_back<Binary>(answer, rounded, op, number, float_type, span);
        _current_block->emplace_back<Store>(result, answer, span);
        _connect(merge, span);
    }

    { // Otherwise the number is whole, and only the power of two above every integer doesn't fit into the integer
        _current_block = exact_block;

        const Immediate limit = std::ldexp(1.0, std::get<sem::Integral>(integer_type).digits());

        auto above = _make_temporary(sem::BOOL_TYPE);
        _current_block->emplace_back<Binary>(above, number, Binary::Operator::Equal, limit, float_type, span);

        _current_block->emplace_back<If>(above, integer_block->label(), limit_block->label(), span);
        _current_block->set_branch(limit_block);
        _current_block->set_next(integer_block);
    }

    { // That power of two is larger than every integer
        _current_block = limit_block;
        _current_block->emplace_back<Store>(result, holds_if_less(op), span);
        _connect(merge, span);
    }

    { // Every other whole number fits into the integer as it is
        _current_block = integer_block;

        auto converted = _make_temporary(integer_type);
        _current_block->emplace_back<Cast>(converted, number, float_type, span);

        auto answer = _make_temporary(sem::BOOL_TYPE);
        _current_block->emplace_back<Binary>(answer, integer, op, converted, integer_type, span);
        _current_block->emplace_back<Store>(result, answer, span);
        _connect(merge, span);
    }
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
            const auto& negation = std::get<Binary>(
                _current_block->emplace_back<Binary>(temp, zero, Binary::Operator::Sub, expression, type, node.span()));
            if (negation.can_overflow()) {
                _check_overflow(temp, "negated value", node.span());
            }
            _current_operand = temp;
            break;
        }
    }
}

void Generator::visit(ast::Cast& node) {
    const auto expression = _generate_operand(*node.expression());

    _check_range(expression, node.from(), node.to().value, node.span());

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

void Generator::_stop_if_any(const sem::Type& type,
                             const std::vector<StopConditions>& groups,
                             std::string message,
                             const pretty_diagnostics::Span& span) {
    auto* stop_block = _current_function->emplace_back(_make_label_symbol());
    stop_block->emplace_back<Stop>(std::move(message), span);

    for (const auto& conditions : groups) {
        // As soon as one condition doesn't hold, the program goes on with the next group
        auto* next_block = _current_function->emplace_back(_make_label_symbol());

        for (const auto& condition : conditions) {
            const auto is_last = &condition == &conditions.back();
            auto* holds_block = is_last ? stop_block : _current_function->emplace_back(_make_label_symbol());

            auto result = _make_temporary(sem::BOOL_TYPE);
            _current_block->emplace_back<Binary>(result, condition.value, condition.op, condition.bound, type, span);

            auto* true_block = condition.negated ? next_block : holds_block;
            auto* false_block = condition.negated ? holds_block : next_block;
            _current_block->emplace_back<If>(result, false_block->label(), true_block->label(), span);
            _current_block->set_branch(true_block);
            _current_block->set_next(false_block);

            _current_block = holds_block;
        }

        _current_block = next_block;
    }
}

void Generator::_stop_if(const Operand& condition, std::string message, const pretty_diagnostics::Span& span) {
    auto* stop_block = _current_function->emplace_back(_make_label_symbol());
    stop_block->emplace_back<Stop>(std::move(message), span);

    auto* continue_block = _current_function->emplace_back(_make_label_symbol());
    _current_block->emplace_back<If>(condition, continue_block->label(), stop_block->label(), span);
    _current_block->set_branch(stop_block);
    _current_block->set_next(continue_block);

    _current_block = continue_block;
}

void Generator::_check_overflow(const Variable& result,
                                const std::string_view name,
                                const pretty_diagnostics::Span& span) {
    // The status directly follows the calculation, which only it can ask about
    auto overflowed = _make_temporary(sem::BOOL_TYPE);
    _current_block->emplace_back<Status>(overflowed, Status::Kind::Overflow, result, span);
    _stop_if(overflowed, std::format("The {} doesn't fit into @{}", name, result.type()), span);
}

void Generator::_check_division(const Operand& dividend,
                                const Operand& divisor,
                                const sem::Type& type,
                                const pretty_diagnostics::Span& span) {
    const auto* integral = std::get_if<sem::Integral>(&type);
    if (!integral) {
        return;
    }

    const StopCondition by_zero{
        .value = divisor,
        .op = Binary::Operator::Equal,
        .bound = make_integral_immediate(INTEGER_ZERO, *integral),
    };
    _stop_if_any(type, { { by_zero } }, "Division by zero", span);

    if (!integral->sign()) {
        return;
    }

    const StopCondition by_minus_one{
        .value = divisor,
        .op = Binary::Operator::Equal,
        .bound = make_integral_bound(INTEGER_MINUS_ONE, *integral),
    };

    const StopCondition smallest_dividend{
        .value = dividend,
        .op = Binary::Operator::Equal,
        .bound = make_integral_bound(integral->min(), *integral),
    };

    const auto message = std::format("The {} doesn't fit into @{}", result_name(Binary::Operator::Div), type);
    _stop_if_any(type, { { by_minus_one, smallest_dividend } }, message, span);
}

void Generator::_check_range(const Operand& value,
                             const sem::Type& from,
                             const sem::Type& to,
                             const pretty_diagnostics::Span& span) {
    if (to.holds_all_values_of(from)) {
        return;
    }

    const auto groups = std::visit(
        match{
            [&](const sem::Integral& source, const sem::Integral& target) {
                std::vector<StopConditions> result;

                if (source.min() < target.min()) {
                    const auto minimum = make_integral_bound(target.min(), source);
                    result.push_back({ { .value = value, .op = Binary::Operator::LessThan, .bound = minimum } });
                }

                if (source.max() > target.max()) {
                    const auto maximum = make_integral_bound(static_cast<int64_t>(target.max()), source);
                    result.push_back({ { .value = value, .op = Binary::Operator::GreaterThan, .bound = maximum } });
                }

                return result;
            },
            [&](const sem::Floating& source, const sem::Integral& target) {
                // The fraction is cut off, so a value fits if it lies between the first values outside the range. Both
                // comparisons are false for NaN, which stops too.
                const auto limit = std::ldexp(1.0L, target.digits());

                // The smallest value that fits is 0 or -2^digits. The value below it by one is the first one outside,
                // if the floating-point type can represent it exactly, and otherwise the smallest value is the bound.
                const auto minimum = target.sign() ? -limit : 0.0L;
                const auto exact = !target.sign() || target.digits() < source.digits();
                const auto lowest = exact ? minimum - 1 : minimum;
                const auto above = exact ? Binary::Operator::GreaterThan : Binary::Operator::GreaterEqual;

                const StopCondition below_limit{
                    .value = value,
                    .op = Binary::Operator::LessThan,
                    .bound = make_floating_immediate(limit, source),
                    .negated = true,
                };
                const StopCondition above_lowest{
                    .value = value,
                    .op = above,
                    .bound = make_floating_immediate(lowest, source),
                    .negated = true,
                };
                return std::vector<StopConditions>{ { below_limit }, { above_lowest } };
            },
            [&](const sem::Floating& source, const sem::Floating& target) {
                // The largest f32 is 2^128 - 2^104, and every value from the middle to the next power of two,
                // 2^128 - 2^103, rounds to 2^128, which is infinity as an f32. Infinity and NaN exist in both types, so
                // only finite values stop.
                const auto rounds_to_infinity = std::ldexp(1.0L, target.max_exponent()) -
                    std::ldexp(1.0L, target.max_exponent() - target.digits() - 1);
                const auto largest_finite =
                    std::ldexp(1.0L, source.max_exponent()) - std::ldexp(1.0L, source.max_exponent() - source.digits());

                const StopCondition too_large{
                    .value = value,
                    .op = Binary::Operator::GreaterEqual,
                    .bound = make_floating_immediate(rounds_to_infinity, source),
                };
                const StopCondition below_infinity{
                    .value = value,
                    .op = Binary::Operator::LessEqual,
                    .bound = make_floating_immediate(largest_finite, source),
                };
                const StopCondition too_small{
                    .value = value,
                    .op = Binary::Operator::LessEqual,
                    .bound = make_floating_immediate(-rounds_to_infinity, source),
                };
                const StopCondition above_negative_infinity{
                    .value = value,
                    .op = Binary::Operator::GreaterEqual,
                    .bound = make_floating_immediate(-largest_finite, source),
                };
                return std::vector<StopConditions>{
                    { too_large, below_infinity },
                    { too_small, above_negative_infinity },
                };
            },
            // An integer always lies in the range of a floating-point number, and every number becomes a boolean
            [](const auto&, const auto&) { return std::vector<StopConditions>{ }; },
        },
        from,
        to);

    if (groups.empty()) {
        return;
    }

    _stop_if_any(from, groups, std::format("The value doesn't fit into @{}", to), span);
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
