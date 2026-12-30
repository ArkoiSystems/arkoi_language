#include "arkoi_language/x86_64/generator.hpp"

#include <algorithm>
#include <cctype>
#include <format>
#include <optional>
#include <ranges>
#include <span>
#include <utility>

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/utils.hpp"
#include "arkoi_language/x86_64/calling_convention.hpp"

using namespace arkoi::x86_64;
using namespace arkoi;

static constexpr std::string LOCAL_LABEL_PREFIX = ".L";

static constexpr int64_t U64_HIGHEST_BIT = 63;

static constexpr int32_t SYSCALL_WRITE = 1;
static constexpr int32_t SYSCALL_EXIT = 60;
static constexpr int32_t STDERR = 2;

// The other local labels are numbers or name their constant, so this one can't collide with them.
static constexpr std::string STOP_LABEL = "stop";

// C's exit flushes the output that C still buffers, unlike the system call.
static constexpr std::string C_EXIT_FUNCTION = "exit";

// 2^63 is the first value that doesn't fit into a signed 64-bit integer anymore.
static constexpr il::Immediate S64_LIMIT_F64(0x1p63);
static constexpr il::Immediate S64_LIMIT_F32(0x1p63f);

static bool is_wide_immediate(const Operand& operand, const sem::Type& type) {
    const auto* immediate = std::get_if<Immediate>(&operand);
    if (!immediate || type.size() != Size::QWORD) {
        return false;
    }

    // The immediate is sign-extended to 64 bits, thus e.g. 2^64 - 1 is still encodable as -1.
    return immediate->visit(match{
        [](const int64_t value) { return !std::in_range<int32_t>(value); },
        [](const uint64_t value) { return !std::in_range<int32_t>(static_cast<int64_t>(value)); },
        [](const auto&) { return false; },
    });
}

// The quotes allow names that the assembler reserves (e.g. "rax"). Only functions of Arkoi get the prefix, as all
// others must be found under their own name. The name resolver reports functions of C whose name the compiler uses
// itself.
static std::string symbol_name(const std::string& function_name, sem::CallingConvention convention) {
    const auto& prefix = convention == sem::CallingConvention::Arkoi ? sem::ARKOI_SYMBOL_PREFIX : "";
    return std::format("\"{}{}\"", prefix, function_name);
}

// The labels of blocks and constants are local to the file, so they can't collide with the name of a function.
static std::string local_symbol(const std::string& name) {
    return LOCAL_LABEL_PREFIX + name;
}

// The assembler reads a text like C, so quotes, backslashes and bytes that aren't printable ASCII are written as octal
// escape sequences, which keeps the file valid for bytes of UTF-8 and control characters alike.
static std::string assembly_text(const std::string& bytes) {
    std::string text = "\"";
    for (const auto byte : bytes) {
        const auto value = static_cast<unsigned char>(byte);
        if (value == '"' || value == '\\') {
            text += '\\';
            text += byte;
        } else if (std::isprint(value)) {
            text += byte;
        } else {
            text += std::format("\\{:03o}", value);
        }
    }
    return text + "\"";
}

// A register that the calculation overwrites is only saved if it is restored afterwards, as it doesn't get the result,
// or if it holds the right operand, which is read after the register is overwritten
static bool must_save(const Register::Base base, const Operand& result, const Operand& right) {
    return !result.is_register(base) || right.is_register(base);
}

// The position of the comparison or status before the if at the end of the block, if it calculates the condition of
// the if. Only copies may come between them, which keep the flags, so the flags still hold its answer when the if
// jumps.
static std::optional<size_t> branch_answer(il::BasicBlock& block) {
    const auto& instructions = block.instructions();
    if (instructions.empty()) {
        return std::nullopt;
    }

    const auto* branch = std::get_if<il::If>(&instructions.back());
    const auto* condition = branch ? std::get_if<il::Variable>(&branch->condition()) : nullptr;
    if (!condition) {
        return std::nullopt;
    }

    auto index = instructions.size() - 1;
    while (index > 0 && std::holds_alternative<il::Assign>(instructions[index - 1])) {
        index--;
    }

    if (index == 0) {
        return std::nullopt;
    }

    const auto answers = instructions[index - 1].visit(match{
        [&](const il::Binary& binary) { return binary.is_comparison() && binary.result() == *condition; },
        [&](const il::Status& status) { return status.result() == *condition; },
        [](const auto&) { return false; },
    });
    if (!answers) {
        return std::nullopt;
    }

    return index - 1;
}

Assembly Generator::generate() {
    _generate(_module);

    return {
        .text = std::move(_text),
        .data = std::move(_data),
        .rodata = std::move(_rodata),
    };
}

void Generator::_generate(il::Module& module) {
    _directive(".section .data", _data);

    _directive(".intel_syntax noprefix", _text);
    _directive(std::format(".file 1 {:?}", _source->path()), _text);
    _newline(_text);

    // Without this section, the linker assumes that the stack has to be executable.
    _directive(R"(.section .note.GNU-stack, "", @progbits)", _text);

    _directive(".section .text", _text);

    // Without libc, the start is generated, and only once, as several files can be linked together.
    if (const auto main = module.main(); _own_start && main) {
        _directive(std::format(".global {}", sem::START_SYMBOL), _text);
        _label(sem::START_SYMBOL);
        _call(symbol_name(main->name(), main->convention()));
        _mov(RDI, RAX);
        _mov(RAX, SYSCALL_EXIT);
        _syscall();
        _newline(_text);
    }

    for (auto& function : module) {
        _generate(function);
        _newline(_text);
    }

    if (_stops) {
        _generate_stop();
    }
}

void Generator::_generate(il::Function& function) {
    _function = &function;

    const auto symbol = symbol_name(function.name(), function.convention());

    _directive(std::format(".global {}", symbol), _text);
    _directive(std::format(".type {}, @function", symbol), _text);

    _use_counts = function.use_counts();

    _label(symbol);

    // A block that is written right after the current one is reached without a jump
    const auto blocks = function.blocks();
    for (size_t index = 0; index < blocks.size(); index++) {
        const auto has_following = index + 1 < blocks.size();
        _following_label = has_following ? std::optional(local_symbol(blocks[index + 1]->label())) : std::nullopt;
        _generate(*blocks[index]);
    }

    _directive(std::format(".size {0}, .-{0}", symbol), _text);
}

void Generator::_generate(il::BasicBlock& block) {
    // Reset the debug span every time a new basic block is generated.
    _debug_span = { };

    if (_function->entry() == &block) {
        if (_current_resolver().needs_frame()) {
            _enter(_current_resolver().stack_size());
        }

        for (const auto& base : _current_resolver().saved_registers()) {
            _push(Register(base, Size::QWORD));
        }
    } else {
        // Just a normal block.
        _label(local_symbol(block.label()));
    }

    // The comparison or status and the if after it are generated together, so the if jumps on the flags directly
    const auto instructions = std::span(block.instructions());
    const auto answer = branch_answer(block);

    for (auto& instruction : instructions.first(answer.value_or(instructions.size()))) {
        _generate(instruction);
    }

    if (answer) {
        _generate_branch(instructions.subspan(*answer));
    }

    if (_function->exit() == &block) {
        for (const auto& base : std::views::reverse(_current_resolver().saved_registers())) {
            _pop(Register(base, Size::QWORD));
        }

        if (_current_resolver().needs_frame()) {
            _leave();
        }

        _ret();
    }
}

void Generator::_generate(il::Instruction& instruction) {
    _begin(instruction);

    instruction.visit(match{
        [&](il::Return& ret) { _generate(ret); },
        [&](il::Binary& binary) { _generate(binary); },
        [&](il::Cast& cast) { _generate(cast); },
        [&](il::Call& call) { _generate(call); },
        [&](il::If& branch) { _generate(branch); },
        [&](il::Goto& jump) { _generate(jump); },
        [&](il::Unreachable& unreachable) { _generate(unreachable); },
        [&](il::Stop& stop) { _generate(stop); },
        [&](il::Status& status) { _generate(status); },
        [&](il::Store& store) { _generate(store); },
        [&](il::Load& load) { _generate(load); },
        [&](il::Assign& assign) { _generate(assign); },
        [&](il::Text& text) { _generate(text); },
        [](const auto&) { },
    });

    // Whenever a call instruction is generated, reset the debug span so a new debug line will
    // be created.
    if (std::holds_alternative<il::Call>(instruction)) {
        _debug_span = { };
    }
}

void Generator::_begin(const il::Instruction& instruction) {
    _directive(std::format("\t# {}", instruction), _text);

    // Every instruction except a status can change the flags
    if (!std::holds_alternative<il::Status>(instruction)) {
        _flags.reset();
    }

    if (!(std::holds_alternative<il::Argument>(instruction) || std::holds_alternative<il::Alloca>(instruction))) {
        _debug_line(instruction);
    }
}

void Generator::_generate_branch(const std::span<il::Instruction> instructions) {
    auto& answer = instructions.front();
    auto& branch = std::get<il::If>(instructions.back());

    _begin(answer);

    const auto condition = answer.visit(match{
        [&](const il::Binary& binary) { return _comparison(binary); },
        [&](const il::Status& status) { return _status(status); },
        [](const auto&) -> Condition { throw utils::InternalError("Only a comparison or a status answers an if"); },
    });

    // The answer is only written if another instruction than the if reads it too
    if (_use_counts.at(branch.condition()) > 1) {
        _set(condition, _load(branch.condition()));
    }

    // The copies in between only move values, which keeps the flags
    for (auto& copy : instructions.subspan(1, instructions.size() - 2)) {
        _generate(copy);
    }

    _begin(branch);
    _branch(condition, local_symbol(branch.branch()), local_symbol(branch.next()));
}

void Generator::_generate(il::Binary& instruction) {
    if (instruction.is_comparison()) {
        const auto condition = _comparison(instruction);
        return _set(condition, _load(instruction.result()));
    }

    const auto result = _load(instruction.result());
    const auto left = _load(instruction.left());
    const auto right = _load(instruction.right());

    const auto& type = instruction.op_type();

    std::optional<Condition> overflow;
    switch (instruction.op()) {
        case il::Binary::Operator::Add: {
            overflow = _add(result, left, right, type);
            break;
        }
        case il::Binary::Operator::Sub: {
            overflow = _sub(result, left, right, type);
            break;
        }
        case il::Binary::Operator::Mul: {
            overflow = _mul(result, left, right, type);
            break;
        }
        case il::Binary::Operator::Div: {
            _div(result, left, right, type);
            break;
        }
        case il::Binary::Operator::GreaterThan:
        case il::Binary::Operator::LessThan:
        case il::Binary::Operator::GreaterEqual:
        case il::Binary::Operator::LessEqual:
        case il::Binary::Operator::Equal:
        case il::Binary::Operator::NotEqual: {
            throw utils::InternalError("A comparison isn't a calculation");
        }
    }

    // A status directly after the calculation reads the flags, which nothing in between changes
    if (overflow) {
        _flags = Flags{ .variable = instruction.result(), .overflow = *overflow };
    }
}

std::optional<Condition> Generator::_add(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (left != result || !std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // Depending on the size of the type, either choose addsd or addss.
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_addsd : &Generator::_addss;
        (this->*instruction)(left, right);

        // Finally, store the lhs (where the result is written to) to the result operand.
        _store(left, result, type);

        return std::nullopt;
    }

    // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
    // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
    if (left != result || !std::holds_alternative<Register>(left)) {
        left = _store_temp_1(left, type);
    }

    // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
    if (is_wide_immediate(right, type)) {
        right = _store_temp_2(right, type);
    }

    _add(left, right);

    // Finally, store the lhs (where the result is written to) to the result operand.
    _store(left, result, type);

    // The carry flag tells whether an unsigned result fits, and the overflow flag whether a signed one does
    return type.is_signed() ? Condition::Overflow : Condition::Carry;
}

std::optional<Condition> Generator::_sub(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (left != result || !std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // Depending on the size of the type, either choose subsd or subss.
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_subsd : &Generator::_subss;
        (this->*instruction)(left, right);

        // Finally, store the lhs (where the result is written to) to the result operand.
        _store(left, result, type);

        return std::nullopt;
    }

    // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
    // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
    if (left != result || !std::holds_alternative<Register>(left)) {
        left = _store_temp_1(left, type);
    }

    // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
    if (is_wide_immediate(right, type)) {
        right = _store_temp_2(right, type);
    }

    _sub(left, right);

    // Finally, store the lhs (where the result is written to) to the result operand.
    _store(left, result, type);

    // The carry flag tells whether an unsigned result fits, and the overflow flag whether a signed one does
    return type.is_signed() ? Condition::Overflow : Condition::Carry;
}

std::optional<Condition> Generator::_mul(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (left != result || !std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // Depending on the size of the type, either choose mulsd or mulss.
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_mulsd : &Generator::_mulss;
        (this->*instruction)(left, right);

        // Finally, store the lhs (where the result is written to) to the result operand.
        _store(left, result, type);

        return std::nullopt;
    }

    if (type.is_signed() && type.size() != Size::BYTE) {
        // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
        // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
        if (left != result || !std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
        if (is_wide_immediate(right, type)) {
            right = _store_temp_2(right, type);
        }

        // This imul calculates at the width of the type, so its flags tell whether the signed product fits.
        _imul(left, right);

        // Finally, store the lhs (where the result is written to) to the result operand.
        _store(left, result, type);

        return Condition::Overflow;
    }

    // There is no imul with two 8-bit operands, and the flags of imul only tell whether a signed product fits. Thus
    // an unsigned product and one of 8 bits are calculated in A, which gets the whole product.
    _calculate_in_a(result, left, right, type, &Generator::_multiply_a);

    // mul and imul set the overflow and the carry flag together, so either one tells whether the product fits. Like a
    // sum, a signed product uses the overflow flag and an unsigned one the carry flag.
    return type.is_signed() ? Condition::Overflow : Condition::Carry;
}

void Generator::_div(const Operand& result, Operand left, const Operand& right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (left != result || !std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // Depending on the size of the type, either choose divsd or divss.
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_divsd : &Generator::_divss;
        (this->*instruction)(left, right);

        // Finally, store the lhs (where the result is written to) to the result operand.
        _store(left, result, type);
    } else {
        _calculate_in_a(result, left, right, type, &Generator::_divide_a);
    }
}

void Generator::_calculate_in_a(const Operand& result,
                                const Operand& left,
                                Operand right,
                                const sem::Type& type,
                                void (Generator::*calculate)(const Operand&, const sem::Type&)) {
    // The instruction writes its result to A and, except for 8 bits, also to D. Both registers might hold values that
    // are still needed, thus the ones it uses are saved in the temp registers. Pushing them isn't an option, as leaf
    // functions address their locals relative to RSP (red zone).
    std::optional<Register> saved_a;
    if (must_save(Register::Base::A, result, right)) {
        saved_a = _store_temp_1(RAX, sem::U64_TYPE);
    }
    std::optional<Register> saved_d;
    if (type.size() != Size::BYTE && must_save(Register::Base::D, result, right)) {
        saved_d = _store_temp_2(RDX, sem::U64_TYPE);
    }

    // The right operand can't be an immediate, as the instruction only accepts mem/reg. It also can't be A or a saved
    // D, as both are overwritten before the calculation, thus their saved copies are used instead.
    right = right.visit(match{
        [&](const Immediate& immediate) -> Operand { return _integral_constant(immediate, type.size()); },
        [&](const Register& reg) -> Operand {
            if (reg.base() == Register::Base::A && saved_a) {
                return Register(saved_a->base(), reg.size());
            }
            if (reg.base() == Register::Base::D && saved_d) {
                return Register(saved_d->base(), reg.size());
            }
            return reg;
        },
        // Memory can be read directly
        [](const auto& other) -> Operand { return other; },
    });

    // Store the lhs operand in the A register. This is also valid if the lhs is in D, as D is still untouched.
    const auto a_reg = Register(Register::Base::A, type.size());
    _store(left, a_reg, type);

    (this->*calculate)(right, type);

    // Store the result and restore both registers, except the one that is the result operand. These are only moves,
    // which keep the flags of the calculation.
    _store(a_reg, result, type);
    if (saved_a && !result.is_register(Register::Base::A)) {
        _store(*saved_a, RAX, sem::U64_TYPE);
    }

    if (saved_d && !result.is_register(Register::Base::D)) {
        _store(*saved_d, RDX, sem::U64_TYPE);
    }
}

void Generator::_multiply_a(const Operand& factor, const sem::Type& type) {
    if (type.is_signed()) {
        _imul(factor);
    } else {
        _umul(factor);
    }
}

void Generator::_divide_a(const Operand& divisor, const sem::Type& type) {
    // Extend the dividend to twice its size, either with its sign or with zeros. An 8-bit division divides AX,
    // while all larger ones divide D:A.
    if (type.is_signed()) {
        switch (type.size()) {
            case Size::BYTE: _cbw(); break;
            case Size::WORD: _cwd(); break;
            case Size::DWORD: _cdq(); break;
            case Size::QWORD: _cqo(); break;
        }
    } else if (type.size() == Size::BYTE) {
        _movzx(Register(Register::Base::A, Size::DWORD), Register(Register::Base::A, Size::BYTE));
    } else {
        const auto d_reg = Register(Register::Base::D, type.size());
        _xor(d_reg, d_reg);
    }

    // Depending on the signess of the integral value, we need to choose idiv or div.
    const auto& instruction = type.is_signed() ? &Generator::_idiv : &Generator::_udiv;
    (this->*instruction)(divisor);
}

void Generator::_compare(Operand first, Operand second, const sem::Type& type) {
    // "ucomisd" and "ucomiss" don't accept a memory operand at first, and "cmp" doesn't accept an immediate there or
    // two memory operands. If the first one is a register, the second one can be anything.
    if (!std::holds_alternative<Register>(first)) {
        first = _store_temp_1(first, type);
    }

    // As there are no direct floating immediates (they will always be replaced with memory operands, see _load), the
    // second operand is always a register or in the memory here.
    if (std::holds_alternative<sem::Floating>(type)) {
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
        return (this->*instruction)(first, second);
    }

    // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
    if (is_wide_immediate(second, type)) {
        second = _store_temp_2(second, type);
    }

    _cmp(first, second);
}

Condition Generator::_comparison(const il::Binary& instruction) {
    const auto& type = instruction.op_type();
    const auto op = instruction.op();

    const auto left = _load(instruction.left());
    const auto right = _load(instruction.right());

    // ucomiss and ucomisd set the flags like a comparison of unsigned integers, and a comparison with NaN sets the
    // flags for both "less" and "equal". Thus "less" is turned into "greater" with swapped operands, and equality needs
    // the parity flag, which only NaN sets.
    const auto is_floating = std::holds_alternative<sem::Floating>(type);
    const auto swaps = is_floating && (op == il::Binary::Operator::LessThan || op == il::Binary::Operator::LessEqual);

    _compare(swaps ? right : left, swaps ? left : right, type);

    switch (op) {
        case il::Binary::Operator::GreaterThan: {
            if (is_floating) {
                return Condition::Above;
            }

            return type.is_signed() ? Condition::Greater : Condition::Above;
        }
        case il::Binary::Operator::GreaterEqual: {
            if (is_floating) {
                return Condition::AboveEqual;
            }

            return type.is_signed() ? Condition::GreaterEqual : Condition::AboveEqual;
        }
        case il::Binary::Operator::LessThan: {
            if (is_floating) {
                return Condition::Above;
            }

            return type.is_signed() ? Condition::Less : Condition::Below;
        }
        case il::Binary::Operator::LessEqual: {
            if (is_floating) {
                return Condition::AboveEqual;
            }

            return type.is_signed() ? Condition::LessEqual : Condition::BelowEqual;
        }
        case il::Binary::Operator::Equal: {
            return is_floating ? Condition::OrderedEqual : Condition::Equal;
        }
        case il::Binary::Operator::NotEqual: {
            return is_floating ? Condition::UnorderedOrNotEqual : Condition::NotEqual;
        }
        case il::Binary::Operator::Add:
        case il::Binary::Operator::Sub:
        case il::Binary::Operator::Mul:
        case il::Binary::Operator::Div: {
            throw utils::InternalError("A calculation isn't a comparison");
        }
    }

    std::unreachable();
}

void Generator::_generate(il::Cast& instruction) {
    const auto result = _load(instruction.result());
    const auto source = _load(instruction.source());

    std::visit(
        match{
            [&](const sem::Floating& from, const sem::Floating& to) { _float_to_float(result, source, from, to); },
            [&](const sem::Floating& from, const sem::Integral& to) { _float_to_int(result, source, from, to); },
            [&](const sem::Floating& from, const sem::Boolean&) { _float_to_bool(result, source, from); },
            [&](const sem::Integral& from, const sem::Integral& to) { _int_to_int(result, source, from, to); },
            [&](const sem::Integral& from, const sem::Floating& to) { _int_to_float(result, source, from, to); },
            [&](const sem::Integral& from, const sem::Boolean& to) { _int_to_bool(result, source, from, to); },
            [&](const sem::Boolean& from, const sem::Floating& to) { _bool_to_float(result, source, from, to); },
            [&](const sem::Boolean& from, const sem::Integral& to) { _bool_to_int(result, source, from, to); },
            [&](const sem::Boolean&, const sem::Boolean& to) { _store(source, result, to); },
            [](const auto&, const auto&) { throw utils::InternalError("Only numbers and booleans can be converted"); },
        },
        instruction.from(),
        instruction.result().type());
}

void Generator::_float_to_float(const Operand& result,
                                Operand source,
                                const sem::Floating& from,
                                const sem::Floating& to) {
    // If both are the same, a simple move will fulfill
    if (from == to) {
        return _store(source, result, to);
    }

    const auto* source_reg = std::get_if<Register>(&source);
    const auto* result_reg = std::get_if<Register>(&result);
    if (!source_reg || !result_reg || source_reg->base() != result_reg->base()) {
        source = _store_temp_1(source, from);
    }

    auto converted_source = std::get<Register>(source);
    converted_source.set_size(to.size());

    const auto& instruction = (from.size() == Size::QWORD) ? &Generator::_cvtsd2ss : &Generator::_cvtss2sd;
    (this->*instruction)(converted_source, source);

    _store(converted_source, result, to);
}

void Generator::_int_to_int(const Operand& result, Operand source, const sem::Integral& from, const sem::Integral& to) {
    // If both are the same exact type, store the source in the result.
    if (from == to) {
        return _store(source, result, to);
    }

    if (!from.sign() && from.size() == Size::DWORD && to.size() == Size::QWORD) {
        // This catches the case when you want to transform a 32bit unsigned integer to a 64bit integer. Only the
        // signess of the from-type decides how the value is extended, thus the one of the to-type doesn't matter.
        // There is no zero extension of such operand types, as all 32bit operations implicitly zero-extend 32bit to
        // 64bit.
        auto temp_1_32 = _temp_1_register(from);
        _store(source, temp_1_32, from);

        auto temp_1_64 = _temp_1_register(to);
        _store(temp_1_64, result, to);
    } else if (from.sign() && from.size() == Size::DWORD && to.size() == Size::QWORD) {
        // This is another case where a 32bit signed integer is converted to a 64bit integer. The standard movsx is
        // not applicable to this case, thus there is the movsxd instruction that covers this case.

        // movsxd only works with reg:mem or reg:reg, thus convert imm to reg.
        if (std::holds_alternative<Immediate>(source)) {
            // TODO: Look if a simple mov is safe as there is a mov reg64:imm64
            source = _store_temp_1(source, from);
        }

        if (std::holds_alternative<Register>(result)) {
            _movsxd(std::get<Register>(result), source);
        } else {
            auto converted_source = _temp_1_register(to);
            _movsxd(converted_source, source);
            _store(converted_source, result, to);
        }
    } else if (from.size() >= to.size()) {
        // This case will resolve the problem when the from-type is greater than the to-type or if they are same-sized
        // but with different signess.

        // First, adjust the source to always be a register of the from-type.
        const auto adjusted_source = _store_temp_1(source, from);
        // Then use the part of the register that is actually needed (the register part of to-size).
        auto sized_source = Register(adjusted_source.base(), to.size());

        // Store the valid sized register in the result (can be either of type mem or reg).
        _store(sized_source, result, to);
    } else if (from.size() < to.size()) {
        // Here only from-types that are smaller than to-types will be proceeded. Depending on the signess of the
        // from-type, we first need to zero/sign extend the source.

        // movsx/movzx only works with reg:mem or reg:reg, thus convert imm to reg.
        if (std::holds_alternative<Immediate>(source)) {
            source = _store_temp_1(source, from);
        }

        // Either choose the movsx or movzx instruction based on the from-signess.
        const auto& instruction = from.sign() ? &Generator::_movsx : &Generator::_movzx;

        if (std::holds_alternative<Register>(result)) {
            (this->*instruction)(std::get<Register>(result), source);
        } else {
            auto converted_source = _temp_1_register(to);
            (this->*instruction)(converted_source, source);
            _store(converted_source, result, to);
        }
    }
}

void Generator::_float_to_int(const Operand& result,
                              const Operand& source,
                              const sem::Floating& from,
                              const sem::Integral& to) {
    if (!to.sign() && to.size() == Size::QWORD) {
        return _float_to_u64(result, source, from);
    }

    // Get an int register that can hold every value of the to-type as a signed integer of at least 32 bits, as
    // cvttsd2si/cvttss2si only produce those (e.g. a u32 needs the 64-bit form).
    auto temp_size = Size::DWORD;
    if (to.size() == Size::QWORD || (!to.sign() && to.size() == Size::DWORD)) {
        temp_size = Size::QWORD;
    }
    const auto temp_1_int = _temp_1_register(sem::Integral(temp_size, to.sign()));

    // Either use the cvttsd2si/cvttss2si instruction based on the from-size.
    const auto& instruction = (from.size() == Size::QWORD) ? &Generator::_cvttsd2si : &Generator::_cvttss2si;
    (this->*instruction)(temp_1_int, source);

    // Get the correct sized temp register.
    auto temp_sized = _temp_1_register(to);

    // Store the converted operand in the result (can be either of type mem or reg).
    _store(temp_sized, result, to);
}

void Generator::_float_to_u64(const Operand& result, const Operand& source, const sem::Floating& from) {
    const auto is_double = (from.size() == Size::QWORD);
    const auto limit = _load(is_double ? S64_LIMIT_F64 : S64_LIMIT_F32);

    const auto value = _store_temp_1(source, from);
    const auto converted = _temp_1_register(sem::U64_TYPE);
    const auto large_label = _local_label();
    const auto done_label = _local_label();

    const auto& compare = is_double ? &Generator::_ucomisd : &Generator::_ucomiss;
    const auto& convert = is_double ? &Generator::_cvttsd2si : &Generator::_cvttss2si;
    const auto& subtract = is_double ? &Generator::_subsd : &Generator::_subss;

    // Values below 2^63 can be converted directly.
    (this->*compare)(value, limit);
    _jump(Condition::AboveEqual, large_label);
    (this->*convert)(converted, value);
    _jmp(done_label);

    // Larger values are converted after subtracting 2^63, which is then added back by setting the highest bit.
    _label(large_label);
    (this->*subtract)(value, limit);
    (this->*convert)(converted, value);
    _btc(converted, U64_HIGHEST_BIT);

    _label(done_label);
    _store(converted, result, sem::U64_TYPE);
}

void Generator::_float_to_bool(const Operand& result, const Operand& source, const sem::Floating& from) {
    // Compare the source with 0.0, which is put into a temporary register.
    const auto zero = _temp_2_register(from);
    _xorps(zero, zero);

    const auto& instruction = (from.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
    (this->*instruction)(zero, source);

    // NaN isn't 0.0 either, so it is true.
    _set(Condition::UnorderedOrNotEqual, result);
}

void Generator::_int_to_float(const Operand& result,
                              Operand source,
                              const sem::Integral& from,
                              const sem::Floating& to) {
    if (!from.sign() && from.size() == Size::QWORD) {
        return _u64_to_float(result, source, to);
    }

    // All used instructions only support reg:mem or reg:reg, thus we need to transform imm to reg.
    if (std::holds_alternative<Immediate>(source)) {
        source = _store_temp_1(source, from);
    }

    if (from.size() < Size::DWORD) {
        // cvtsi2ss/cvtsi2sd only supports 32bit/64bit, thus we need to zero/sign-extend the integer to 32bit.

        // The converted source register with a size of 32bit.
        auto converted_source = _temp_1_register(sem::Integral(Size::DWORD, from.sign()));

        // Either choose the movsx or movzx instruction based on the signess.
        const auto& instruction = from.sign() ? &Generator::_movsx : &Generator::_movzx;
        (this->*instruction)(converted_source, source);

        // Assign the converted source to the source operand.
        source = converted_source;
    } else if (!from.sign() && from.size() == Size::DWORD) {
        // cvtsi2ss/cvtsi2sd only convert signed integers, thus a u32 is converted as a 64-bit integer to cover its
        // full range. Moving it into a 32-bit register already zero-extends it to 64 bits.
        auto extended_source = _store_temp_1(source, from);
        extended_source.set_size(Size::QWORD);
        source = extended_source;
    }

    // A temporary floating register that is needed to hold the converted integer.
    auto temp_1_sse = _temp_1_register(to);

    // Either choose the cvtsi2ss/cvtsi2sd instruction based on the size.
    const auto& instruction = (to.size() == Size::QWORD) ? &Generator::_cvtsi2sd : &Generator::_cvtsi2ss;
    (this->*instruction)(temp_1_sse, source);

    // Finally, store the calculated result in the result operand.
    _store(temp_1_sse, result, to);
}

void Generator::_u64_to_float(const Operand& result, const Operand& source, const sem::Floating& to) {
    const auto value = _store_temp_1(source, sem::U64_TYPE);
    const auto halved = _temp_2_register(sem::U64_TYPE);
    const auto converted = _temp_1_register(to);
    const auto large_label = _local_label();
    const auto done_label = _local_label();

    const auto is_double = (to.size() == Size::QWORD);
    const auto& convert = is_double ? &Generator::_cvtsi2sd : &Generator::_cvtsi2ss;
    const auto& add = is_double ? &Generator::_addsd : &Generator::_addss;

    // Values below 2^63 are positive as a signed integer, thus they can be converted directly.
    _test(value, value);
    _jump(Condition::Sign, large_label);
    (this->*convert)(converted, value);
    _jmp(done_label);

    // Larger values are halved, converted and doubled again. The lowest bit is kept, so the halved value still
    // rounds the same way as the original one.
    _label(large_label);
    _mov(halved, value);
    _shr(halved, 1);
    _and(value, 1);
    _or(halved, value);
    (this->*convert)(converted, halved);
    (this->*add)(converted, converted);

    _label(done_label);
    _store(converted, result, to);
}

void Generator::_int_to_bool(const Operand& result, Operand source, const sem::Integral& from, const sem::Boolean& to) {
    // If the source holds an immediate, instead turn it into a register.
    if (std::holds_alternative<Immediate>(source)) {
        source = _store_temp_1(source, from);
    }

    const auto temp_1_int = _temp_1_register(to);

    // Compare the source integer with 0.
    _cmp(source, 0);
    // Set the first temp register if it is not equal to zero.
    _set(Condition::NotEqual, temp_1_int);

    // Finally, store the calculated result in the result operand.
    _store(temp_1_int, result, to);
}

void Generator::_bool_to_float(const Operand& result,
                               Operand source,
                               const sem::Boolean& from,
                               const sem::Floating& to) {
    // If the source holds an immediate, instead turn it into a register.
    if (std::holds_alternative<Immediate>(source)) {
        source = _store_temp_1(source, from);
    }

    // One sse and one int register is needed to transform a bool to a float.
    const auto temp_1_int = _temp_1_register(sem::U32_TYPE);
    const auto temp_1_sse = _temp_1_register(to);

    // Zero-extend the bool to 32bit.
    _movzx(temp_1_int, source);

    // Convert the 32bit integer to either a float (cvtsi2ss) or double (cvtsi2sd).
    const auto& instruction = (to.size() == Size::QWORD) ? &Generator::_cvtsi2sd : &Generator::_cvtsi2ss;
    (this->*instruction)(temp_1_sse, temp_1_int);

    // Finally, store the calculated result in the result operand.
    _store(temp_1_sse, result, to);
}

void Generator::_bool_to_int(const Operand& result, Operand source, const sem::Boolean& from, const sem::Integral& to) {
    if (to.size() == Size::BYTE) {
        // If we want to store a boolean in a 8bit integer we do not need to change anything.

        // Thus we will just store the source in the result (can be either of type mem or reg).
        _store(source, result, to);
    } else {
        // Here we will convert from 8bit boolean to a 16, 32 or 64bit integer. We just need to zero-extend the boolean
        // and then store the result.

        // If the source holds an immediate, instead turn it into a register.
        if (std::holds_alternative<Immediate>(source)) {
            source = _store_temp_1(source, from);
        }

        // This will create a register of to-size that will hold the converted operand.
        auto converted_source = _temp_1_register(to);

        // Zero-extend the source to the right size.
        _movzx(converted_source, source);

        // Store the converted operand in the result (can be either of type mem or reg).
        _store(converted_source, result, to);
    }
}

void Generator::_generate(il::Call& instruction) {
    const auto& [arguments, stack_size] = _current_resolver().call_frames().at(&instruction);

    const auto result = _load(instruction.result());
    const auto type = instruction.result().type();

    if (stack_size != 0) {
        _sub(RSP, stack_size);
    }

    for (const auto& argument : arguments) {
        _generate_argument(*argument);
    }

    _call(symbol_name(instruction.name(), instruction.convention()));

    if (stack_size != 0) {
        _add(RSP, stack_size);
    }

    const auto& convention = CallingConvention::of(instruction.convention());
    const auto return_reg = convention.result_register(type);
    _store(return_reg, result, type);
}

void Generator::_generate(il::Return& instruction) {
    const auto value = _load(instruction.value());
    const auto& type = _function->type();
    const auto& convention = CallingConvention::of(_function->convention());
    _store(value, convention.result_register(type), type);
}

void Generator::_generate_argument(il::Argument& argument) {
    const auto result = _load(argument.result());
    const auto source = _load(argument.source());
    _store(source, result, argument.result().type());
}

void Generator::_generate(il::If& instruction) {
    auto condition = _load(instruction.condition());

    // The test instruction only works with reg:imm, mem:imm, reg:reg, mem:reg, thus we simply put the condition in a
    // register if not already available.
    if (!std::holds_alternative<Register>(condition)) {
        condition = _store_temp_1(condition, sem::BOOL_TYPE);
    }

    _test(condition, condition);
    _branch(Condition::NotEqual, local_symbol(instruction.branch()), local_symbol(instruction.next()));
}

void Generator::_generate(il::Goto& instruction) {
    _continue_at(local_symbol(instruction.label()));
}

void Generator::_generate([[maybe_unused]] il::Unreachable& instruction) {
    _ud2();
}

void Generator::_generate(il::Stop& instruction) {
    const auto span = instruction.span().value();
    const auto start = span.start();
    const auto message = std::format("{}:{}:{}: {}\n",
                                     span.source()->path(),
                                     start.row() + 1,
                                     start.column() + 1,
                                     instruction.message());

    _lea(RSI, _text_place(message));
    _mov(RDX, static_cast<int32_t>(message.size()));
    _jmp(local_symbol(STOP_LABEL));

    _stops = true;
}

void Generator::_generate(il::Status& instruction) {
    const auto condition = _status(instruction);
    _set(condition, _load(instruction.result()));
}

Condition Generator::_status(const il::Status& instruction) {
    // Since the calculation, the result was only moved and other statuses were read, which both keep the flags
    if (!_flags || _flags->variable != instruction.operand()) {
        throw utils::InternalError("The flags of the calculation are no longer valid");
    }

    // NOLINTNEXTLINE(readability-trivial-switch)
    switch (instruction.kind()) {
        case il::Status::Kind::Overflow: return _flags->overflow;
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

void Generator::_generate_stop() {
    _label(local_symbol(STOP_LABEL));

    _mov(RDI, STDERR);
    _mov(RAX, SYSCALL_WRITE);
    _syscall();

    _mov(RDI, STOP_EXIT_CODE);
    if (_own_start) {
        // Without libc, nothing buffers the output, so the system call can exit directly.
        _mov(RAX, SYSCALL_EXIT);
        _syscall();
    } else {
        // The stack must be aligned for a call, which a function without calls doesn't keep
        const auto alignment = CallingConvention::of(sem::CallingConvention::C).stack_alignment;
        _and(RSP, -static_cast<int32_t>(alignment));
        _call(symbol_name(C_EXIT_FUNCTION, sem::CallingConvention::C));
    }

    _newline(_text);
}

void Generator::_generate(il::Store& instruction) {
    const auto result = _load(instruction.result());
    const auto source = _load(instruction.source());
    const auto type = instruction.result().type();
    _store(source, result, type);
}

void Generator::_generate(il::Load& instruction) {
    const auto result = _load(instruction.result());
    const auto source = _load(instruction.source());
    const auto type = instruction.result().type();
    _store(source, result, type);
}

void Generator::_generate(il::Assign& instruction) {
    const auto result = _load(instruction.result());
    const auto immediate = _load(instruction.value());
    const auto type = instruction.result().type();
    _store(immediate, result, type);
}

void Generator::_generate(il::Text& instruction) {
    const auto result = _load(instruction.result());
    const auto type = instruction.result().type();

    // Only lea moves an address, and only into a register.
    const auto* result_register = std::get_if<Register>(&result);
    const auto address = result_register ? *result_register : _temp_1_register(type);
    _lea(address, _text_place(instruction.bytes()));
    _store(address, result, type);
}

Memory Generator::_integral_constant(const Immediate& immediate, const Size size) {
    const auto name = local_symbol(std::format("int{}", _constants++));

    const auto* const directive = (size == Size::QWORD) ? ".quad" : ".long";
    _directive(std::format("\t{}: {}\t{}", name, directive, immediate), _data);

    return { size, name };
}

Memory Generator::_text_place(const std::string& bytes) {
    auto [entry, inserted] = _text_labels.try_emplace(bytes);
    if (!inserted) {
        return { Size::QWORD, entry->second };
    }

    if (_rodata.empty()) {
        _directive(".section .rodata", _rodata);
    }

    entry->second = local_symbol(std::format("text{}", _constants++));
    _directive(std::format("\t{}: .string\t{}", entry->second, assembly_text(bytes)), _rodata);

    return { Size::QWORD, entry->second };
}

std::string Generator::_local_label() {
    return local_symbol(std::format("{}", _labels++));
}

Operand Generator::_load(const il::Operand& operand) {
    return operand.visit(match{
        [&](const il::Immediate& immediate) -> Operand {
            // The floating-point values are written in their shortest form that is still read back
            // exactly (e.g. 1e-07), as std::to_string would only keep six decimal places.
            if (std::holds_alternative<double>(immediate)) {
                const auto name = local_symbol(std::format("float{}", _constants++));
                _directive(std::format("\t{}: .double\t{}", name, std::get<double>(immediate)), _data);
                return Memory(Size::QWORD, name);
            }

            if (std::holds_alternative<float>(immediate)) {
                auto name = local_symbol(std::format("float{}", _constants++));
                _directive(std::format("\t{}: .float\t{}", name, std::get<float>(immediate)), _data);
                return Memory(Size::DWORD, name);
            }

            return std::visit([](const auto& value) -> Immediate { return value; }, immediate);
        },
        [&](const il::Memory& memory) -> Operand { return _current_resolver()[memory]; },
        [&](const il::Variable& variable) -> Operand { return _current_resolver()[variable]; },
    });
}

void Generator::_store(Operand source, const Operand& destination, const sem::Type& type) {
    // If the source and destination is the same, the mov instruction is not needed.
    if (source == destination) {
        return;
    }

    // Since mov instructions only accept operands in the forms (src:dest) reg:mem, mem:reg, imm:reg, or imm:mem,
    // a mem:mem operation must be split into two mov instructions. The same applies to imm:mem with a 64-bit
    // immediate, as only imm:reg accepts those.
    const auto needs_register = std::holds_alternative<Memory>(source) || is_wide_immediate(source, type);
    if (needs_register && std::holds_alternative<Memory>(destination)) {
        source = _store_temp_1(source, type);
    }

    if (std::holds_alternative<sem::Floating>(type)) {
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_movsd : &Generator::_movss;
        (this->*instruction)(destination, source);
    } else {
        _mov(destination, source);
    }
}

Register Generator::_store_temp_1(const Operand& source, const sem::Type& type) {
    auto temp = _temp_1_register(type);
    _store(source, temp, type);
    return temp;
}

Register Generator::_temp_1_register(const sem::Type& type) {
    const auto reg_base = (std::holds_alternative<sem::Floating>(type) ? Register::Base::XMM10 : Register::Base::R10);
    return { reg_base, type.size() };
}

Register Generator::_store_temp_2(const Operand& source, const sem::Type& type) {
    auto temp = _temp_2_register(type);
    _store(source, temp, type);
    return temp;
}

Register Generator::_temp_2_register(const sem::Type& type) {
    const auto reg_base = (std::holds_alternative<sem::Floating>(type) ? Register::Base::XMM11 : Register::Base::R11);
    return { reg_base, type.size() };
}

void Generator::_directive(const std::string& directive, std::vector<AssemblyItem>& output) {
    output.emplace_back(Directive(directive));
}

void Generator::_debug_line(const il::Instruction& instruction) {
    if (!instruction.span().has_value()) {
        return;
    }

    const auto span = instruction.span().value();
    if (_debug_span.has_value() && _debug_span->start().row() == span.start().row()) {
        return;
    }

    _directive(std::format("\t.loc 1 {} 0", span.start().row() + 1), _text);
    _debug_span = span;
}

void Generator::_label(const std::string& name) {
    _text.emplace_back(Label(name));
}

void Generator::_jmp(const std::string& name) {
    _text.emplace_back(Instruction(Instruction::Opcode::JMP, { name }));
}

void Generator::_jump(const Condition condition, const std::string& name) {
    _text.emplace_back(Instruction(jump_opcode(condition), { name }));
}

void Generator::_continue_at(const std::string& name) {
    if (name != _following_label) {
        _jmp(name);
    }
}

void Generator::_branch(Condition condition, std::string branch, std::string next) {
    if (branch == _following_label) {
        condition = invert(condition);
        std::swap(branch, next);
    }

    switch (condition) {
        case Condition::OrderedEqual: {
            _jump(Condition::Parity, next);
            _jump(Condition::Equal, branch);
            break;
        }
        case Condition::UnorderedOrNotEqual: {
            _jump(Condition::Parity, branch);
            _jump(Condition::NotEqual, branch);
            break;
        }
        default: {
            _jump(condition, branch);
            break;
        }
    }

    _continue_at(next);
}

void Generator::_call(const std::string& name) {
    _text.emplace_back(Instruction(Instruction::Opcode::CALL, { name }));
}

void Generator::_movsxd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MOVSXD, { destination, source }));
}

void Generator::_movsd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MOVSD, { destination, source }));
}

void Generator::_movss(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MOVSS, { destination, source }));
}

void Generator::_movzx(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MOVZX, { destination, source }));
}

void Generator::_movsx(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MOVSX, { destination, source }));
}

void Generator::_mov(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MOV, { destination, source }));
}

void Generator::_lea(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::LEA, { destination, source }));
}

void Generator::_push(const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::PUSH, { source }));
}

void Generator::_pop(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::POP, { destination }));
}

void Generator::_addsd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::ADDSD, { destination, source }));
}

void Generator::_addss(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::ADDSS, { destination, source }));
}

void Generator::_add(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::ADD, { destination, source }));
}

void Generator::_subsd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::SUBSD, { destination, source }));
}

void Generator::_subss(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::SUBSS, { destination, source }));
}

void Generator::_sub(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::SUB, { destination, source }));
}

void Generator::_mulsd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MULSD, { destination, source }));
}

void Generator::_mulss(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MULSS, { destination, source }));
}

void Generator::_imul(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::IMUL, { destination, source }));
}

void Generator::_divsd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::DIVSD, { destination, source }));
}

void Generator::_divss(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::DIVSS, { destination, source }));
}

void Generator::_imul(const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::IMUL, { source }));
}

void Generator::_umul(const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::MUL, { source }));
}

void Generator::_idiv(const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::IDIV, { source }));
}

void Generator::_udiv(const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::DIV, { source }));
}

void Generator::_cbw() {
    _text.emplace_back(Instruction(Instruction::Opcode::CBW, { }));
}

void Generator::_cwd() {
    _text.emplace_back(Instruction(Instruction::Opcode::CWD, { }));
}

void Generator::_cdq() {
    _text.emplace_back(Instruction(Instruction::Opcode::CDQ, { }));
}

void Generator::_cqo() {
    _text.emplace_back(Instruction(Instruction::Opcode::CQO, { }));
}

void Generator::_xorps(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::XORPS, { destination, source }));
}

void Generator::_or(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::OR, { destination, source }));
}

void Generator::_xor(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::XOR, { destination, source }));
}

void Generator::_and(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::AND, { destination, source }));
}

void Generator::_shr(const Operand& destination, const Operand& count) {
    _text.emplace_back(Instruction(Instruction::Opcode::SHR, { destination, count }));
}

void Generator::_btc(const Operand& destination, const Operand& bit) {
    _text.emplace_back(Instruction(Instruction::Opcode::BTC, { destination, bit }));
}

void Generator::_ucomisd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::UCOMISD, { destination, source }));
}

void Generator::_ucomiss(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::UCOMISS, { destination, source }));
}

void Generator::_cvtsd2ss(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::CVTSD2SS, { destination, source }));
}

void Generator::_cvtss2sd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::CVTSS2SD, { destination, source }));
}

void Generator::_cvtsi2sd(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::CVTSI2SD, { destination, source }));
}

void Generator::_cvtsi2ss(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::CVTSI2SS, { destination, source }));
}

void Generator::_cvttsd2si(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::CVTTSD2SI, { destination, source }));
}

void Generator::_cvttss2si(const Operand& destination, const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::CVTTSS2SI, { destination, source }));
}

void Generator::_test(const Operand& first, const Operand& second) {
    _text.emplace_back(Instruction(Instruction::Opcode::TEST, { first, second }));
}

void Generator::_cmp(const Operand& first, const Operand& second) {
    _text.emplace_back(Instruction(Instruction::Opcode::CMP, { first, second }));
}

void Generator::_set(const Condition condition, const Operand& destination) {
    switch (condition) {
        case Condition::OrderedEqual: {
            const auto is_number = _temp_1_register(sem::BOOL_TYPE);
            _set(Condition::Equal, destination);
            _set(Condition::NoParity, is_number);
            _and(destination, is_number);
            break;
        }
        case Condition::UnorderedOrNotEqual: {
            const auto is_nan = _temp_1_register(sem::BOOL_TYPE);
            _set(Condition::NotEqual, destination);
            _set(Condition::Parity, is_nan);
            _or(destination, is_nan);
            break;
        }
        default: {
            _text.emplace_back(Instruction(set_opcode(condition), { destination }));
            break;
        }
    }
}

void Generator::_enter(const size_t size) {
    // The instruction only has 16 bits for the size, thus a larger frame is created by its separate steps.
    if (!std::in_range<uint16_t>(size)) {
        _push(RBP);
        _mov(RBP, RSP);
        _sub(RSP, size);
        return;
    }

    _text.emplace_back(Instruction(Instruction::Opcode::ENTER, { size, 0 }));
}

void Generator::_syscall() {
    _text.emplace_back(Instruction(Instruction::Opcode::SYSCALL, { }));
}

void Generator::_leave() {
    _text.emplace_back(Instruction(Instruction::Opcode::LEAVE, { }));
}

void Generator::_ret() {
    _text.emplace_back(Instruction(Instruction::Opcode::RET, { }));
}

void Generator::_ud2() {
    _text.emplace_back(Instruction(Instruction::Opcode::UD2, { }));
}

void Generator::_newline(std::vector<AssemblyItem>& output) {
    _directive("", output);
}

const Resolver& Generator::_current_resolver() const {
    return _mappings.at(_function);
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
