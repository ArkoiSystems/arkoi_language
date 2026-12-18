#include "arkoi_language/x86_64/generator.hpp"

#include <format>
#include <ranges>
#include <set>
#include <utility>

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/il_printer.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::x86_64;
using namespace arkoi;

static constexpr std::string LOCAL_LABEL_PREFIX = ".L";

static constexpr int64_t U64_HIGHEST_BIT = 63;

// 2^63 is the first value that doesn't fit into a signed 64-bit integer anymore.
static constexpr il::Immediate S64_LIMIT_F64(0x1p63);
static constexpr il::Immediate S64_LIMIT_F32(0x1p63f);

static bool is_wide_immediate(const Operand& operand, const sem::Type& type) {
    const auto* immediate = std::get_if<Immediate>(&operand);
    if (!immediate || type.size() != Size::QWORD) {
        return false;
    }

    // The immediate is sign-extended to 64 bits, thus e.g. 2^64 - 1 is still encodable as -1.
    return std::visit(match{
                          [](const int64_t value) { return !std::in_range<int32_t>(value); },
                          [](const uint64_t value) { return !std::in_range<int32_t>(static_cast<int64_t>(value)); },
                          [](const auto&) { return false; },
                      },
                      *immediate);
}

void Generator::run() {
    _module.accept(*this);
}

std::stringstream Generator::output() const {
    std::stringstream output;

    for (const auto& item : this->_text) {
        output << item << "\n";
    }
    for (const auto& item : this->_data) {
        output << item << "\n";
    }

    return output;
}

void Generator::visit(il::Module& module) {
    _directive(".section .data", _data);

    _directive(".intel_syntax noprefix", _text);
    _directive(".file 1 \"" + _source->path() + "\"", _text);
    _newline(_text);

    _directive(".section .text", _text);
    _directive(".global _start", _text);
    _label("_start");
    _call("main");
    _mov(RDI, RAX);
    _mov(RAX, 60);
    _syscall();
    _newline(_text);

    for (auto& function : module) {
        function.accept(*this);
        _newline(_text);
    }
}

void Generator::visit(il::Function& function) {
    _function = &function;

    _directive(".global " + function.name(), _text);
    _directive(".type " + function.name() + ", @function", _text);

    _label(function.name());
    for (auto& block : function) {
        block.accept(*this);
    }


    _directive(".size " + function.name() + ", .-" + function.name(), _text);
}

void Generator::visit(il::BasicBlock& block) {
    // Reset the debug span every time a new basic block is generated.
    _debug_span = { };

    if (_function->entry() == &block) {
        // If we are in a leaf function and the stack size in less or equal to 128 bytes (redzone), we can skip the
        // enter instruction.
        const auto stack_size = current_resolver().stack_size();
        if (!_function->is_leaf() || stack_size > 128) {
            _enter(stack_size);
        }

        const auto& mappings = current_resolver().mappings();
        std::set<Register::Base> saved_registers;

        for (const auto& operand : mappings | std::views::values) {
            auto* reg = std::get_if<Register>(&operand);
            if (!reg) {
                continue;
            }

            const auto base = reg->base();
            const auto is_callee_saved = std::ranges::find(INTEGER_CALLEE_SAVED, base) != INTEGER_CALLEE_SAVED.end();
            if (!is_callee_saved) {
                continue;
            }

            saved_registers.insert(base);
        }

        for (const auto& base : saved_registers) {
            _push(Register(base, Size::QWORD));
        }
    } else {
        // Just a normal block.
        _label(block.label());
    }

    for (auto& instruction : block) {
        std::stringstream output;
        output << "\t# ";
        il::ILPrinter printer(output);
        instruction.accept(printer);

        _directive(output.str(), _text);

        if (!(std::holds_alternative<il::Argument>(instruction) || std::holds_alternative<il::Alloca>(instruction))) {
            _debug_line(instruction);
        }

        instruction.accept(*this);

        // Whenever a call instruction is generated, reset the debug span so a new debug line will
        // be created.
        if (std::holds_alternative<il::Call>(instruction)) {
            _debug_span = { };
        }
    }

    if (_function->exit() == &block) {
        const auto& mappings = current_resolver().mappings();
        std::set<Register::Base> saved_registers;

        for (const auto& operand : mappings | std::views::values) {
            auto* reg = std::get_if<Register>(&operand);
            if (!reg) {
                continue;
            }

            const auto base = reg->base();
            const auto is_callee_saved = std::ranges::find(INTEGER_CALLEE_SAVED, base) != INTEGER_CALLEE_SAVED.end();
            if (!is_callee_saved) {
                continue;
            }

            saved_registers.insert(base);
        }

        for (const auto& base : std::views::reverse(saved_registers)) {
            _pop(Register(base, Size::QWORD));
        }

        // If the function is not a leaf or the stack size exceeds 128 bytes, we need to restore the stack using the
        // leave instruction.
        const auto stack_size = current_resolver().stack_size();
        if (!_function->is_leaf() || stack_size > 128) {
            _leave();
        }

        _ret();
    }
}

void Generator::visit(il::Binary& instruction) {
    const auto result = _load(instruction.result());
    const auto left = _load(instruction.left());
    const auto right = _load(instruction.right());
    const auto& type = instruction.op_type();

    switch (instruction.op()) {
        case il::Binary::Operator::Add: return _add(result, left, right, type);
        case il::Binary::Operator::Sub: return _sub(result, left, right, type);
        case il::Binary::Operator::Mul: return _mul(result, left, right, type);
        case il::Binary::Operator::Div: return _div(result, left, right, type);
        case il::Binary::Operator::GreaterThan: return _gth(result, left, right, type);
        case il::Binary::Operator::LessThan: return _lth(result, left, right, type);
        case il::Binary::Operator::GreaterEqual: return _goe(result, left, right, type);
        case il::Binary::Operator::LessEqual: return _loe(result, left, right, type);
        case il::Binary::Operator::Equal: return _equ(result, left, right, type);
        case il::Binary::Operator::NotEqual: return _neq(result, left, right, type);
    }

    std::unreachable();
}

void Generator::_add(const Operand& result, Operand left, Operand right, const sem::Type& type) {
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
    } else {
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
    }
}

void Generator::_sub(const Operand& result, Operand left, Operand right, const sem::Type& type) {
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
    } else {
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
    }
}

void Generator::_mul(const Operand& result, Operand left, Operand right, const sem::Type& type) {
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
    } else {
        // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
        // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
        if (left != result || !std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
        if (is_wide_immediate(right, type)) {
            right = _store_temp_2(right, type);
        }

        // When discarding the upper part of the multiplication result, imul and mul are indistinguishable. Thus, just
        // imul is used as it also is easier to handle.
        _imul(left, right);

        // Finally, store the lhs (where the result is written to) to the result operand.
        _store(left, result, type);
    }
}

void Generator::_div(const Operand& result, Operand left, Operand right, const sem::Type& type) {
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
        // The div/idiv instruction divides D:A by its operand and writes the quotient to A and the remainder to D.
        // Both registers might hold values that are still needed, thus they are saved in the temp registers. Pushing
        // them isn't an option, as leaf functions address their locals relative to RSP (red zone).
        const auto saved_a = _store_temp_1(RAX, sem::U64_TYPE);
        const auto saved_d = _store_temp_2(RDX, sem::U64_TYPE);

        // The divisor can't be an immediate, as div/idiv only accepts mem/reg. It also can't be A or D, as both are
        // overwritten before the division, thus their saved copies are used instead.
        right = std::visit(
            match{
                [&](const Immediate& immediate) -> Operand { return _integral_constant(immediate, type.size()); },
                [&](const Register& reg) -> Operand {
                    if (reg.base() == Register::Base::A) {
                        return Register(saved_a.base(), reg.size());
                    }
                    if (reg.base() == Register::Base::D) {
                        return Register(saved_d.base(), reg.size());
                    }
                    return reg;
                },
                [&](const Memory& memory) -> Operand { return memory; },
            },
            right);

        // Store the lhs operand in the A register. This is also valid if the lhs is in D, as D is still untouched.
        const auto a_reg = Register(Register::Base::A, type.size());
        _store(left, a_reg, type);

        // Extend the dividend into D:A, either by sign-extending it with cdq/cqo or by zeroing D. Other sizes aren't
        // needed, as integral operands are always promoted to at least 32 bits (see _arithmetic_conversion).
        auto* integral = std::get_if<sem::Integral>(&type);
        const auto is_signed = integral && integral->sign();
        if (is_signed) {
            if (type.size() == Size::QWORD) {
                _cqo();
            } else {
                _cdq();
            }
        } else {
            const auto d_reg = Register(Register::Base::D, type.size());
            _xor(d_reg, d_reg);
        }

        // Depending on the signess of the integral value, we need to choose idiv or div.
        const auto& instruction = is_signed ? &Generator::_idiv : &Generator::_udiv;
        (this->*instruction)(right);

        // Store the quotient and restore both registers, except the one that is the result operand.
        const auto* result_reg = std::get_if<Register>(&result);
        const auto result_is = [&](const Register::Base base) { return result_reg && result_reg->base() == base; };

        _store(a_reg, result, type);
        if (!result_is(Register::Base::A)) {
            _store(saved_a, RAX, sem::U64_TYPE);
        }
        if (!result_is(Register::Base::D)) {
            _store(saved_d, RDX, sem::U64_TYPE);
        }
    }
}

void Generator::_gth(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // Depending on the size of the type, either choose ucomisd or ucomiss.
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
        (this->*instruction)(left, right);

        _seta(result);
    } else {
        // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
        // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
        if (is_wide_immediate(right, type)) {
            right = _store_temp_2(right, type);
        }

        _cmp(left, right);

        const auto* integral = std::get_if<sem::Integral>(&type);
        const auto& instruction = (integral && integral->sign()) ? &Generator::_setg : &Generator::_seta;
        (this->*instruction)(result);
    }
}

void Generator::_lth(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // Depending on the size of the type, either choose ucomisd or ucomiss.
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
        (this->*instruction)(left, right);

        _setb(result);
    } else {
        // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
        // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
        if (is_wide_immediate(right, type)) {
            right = _store_temp_2(right, type);
        }

        _cmp(left, right);

        const auto* integral = std::get_if<sem::Integral>(&type);
        const auto& instruction = (integral && integral->sign()) ? &Generator::_setl : &Generator::_setb;
        (this->*instruction)(result);
    }
}

void Generator::_goe(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // Depending on the size of the type, either choose ucomisd or ucomiss.
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
        (this->*instruction)(left, right);

        _setae(result);
    } else {
        // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
        // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
        if (is_wide_immediate(right, type)) {
            right = _store_temp_2(right, type);
        }

        _cmp(left, right);

        const auto* integral = std::get_if<sem::Integral>(&type);
        const auto& instruction = (integral && integral->sign()) ? &Generator::_setge : &Generator::_setae;
        (this->*instruction)(result);
    }
}

void Generator::_loe(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // Depending on the size of the type, either choose ucomisd or ucomiss.
        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
        (this->*instruction)(left, right);

        _setbe(result);
    } else {
        // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
        // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
        if (is_wide_immediate(right, type)) {
            right = _store_temp_2(right, type);
        }

        _cmp(left, right);

        const auto* integral = std::get_if<sem::Integral>(&type);
        const auto& instruction = (integral && integral->sign()) ? &Generator::_setle : &Generator::_setbe;
        (this->*instruction)(result);
    }
}

void Generator::_equ(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
        (this->*instruction)(left, right);

        _sete(result);
    } else {
        // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
        // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
        if (is_wide_immediate(right, type)) {
            right = _store_temp_2(right, type);
        }

        _cmp(left, right);

        _sete(result);
    }
}

void Generator::_neq(const Operand& result, Operand left, Operand right, const sem::Type& type) {
    if (std::holds_alternative<sem::Floating>(type)) {
        // As there are no direct floating immediates (they will always be replaced with memory operands, see _load),
        // we just need to adjust the lhs to a register, which we always do.
        // Thus left:right will always be reg:mem or reg:reg, which is a valid operand encoding.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        const auto& instruction = (type.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
        (this->*instruction)(left, right);

        _setne(result);
    } else {
        // The only valid combinations of left:right are reg:mem, reg:reg, mem:reg, reg:imm, mem:imm. But as left will
        // always be a register, you only need to care about reg:mem, reg:reg, reg:imm, which covers all other cases.
        if (!std::holds_alternative<Register>(left)) {
            left = _store_temp_1(left, type);
        }

        // A 64-bit immediate can't be encoded in this instruction, thus it must be moved into a register first.
        if (is_wide_immediate(right, type)) {
            right = _store_temp_2(right, type);
        }

        _cmp(left, right);

        _setne(result);
    }
}

void Generator::visit(il::Cast& instruction) {
    const auto result = _load(instruction.result());
    const auto source = _load(instruction.source());

    std::visit(
        match{
            [&](const sem::Floating& from, const sem::Floating& to) { _float_to_float(result, source, from, to); },
            [&](const sem::Floating& from, const sem::Integral& to) { _float_to_int(result, source, from, to); },
            [&](const sem::Floating& from, const sem::Boolean& to) { _float_to_bool(result, source, from, to); },
            [&](const sem::Integral& from, const sem::Integral& to) { _int_to_int(result, source, from, to); },
            [&](const sem::Integral& from, const sem::Floating& to) { _int_to_float(result, source, from, to); },
            [&](const sem::Integral& from, const sem::Boolean& to) { _int_to_bool(result, source, from, to); },
            [&](const sem::Boolean& from, const sem::Floating& to) { _bool_to_float(result, source, from, to); },
            [&](const sem::Boolean& from, const sem::Integral& to) { _bool_to_int(result, source, from, to); },
            [&](const sem::Boolean&, const sem::Boolean& to) { _store(source, result, to); },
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
    _jae(large_label);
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

void Generator::_float_to_bool(const Operand& result,
                               const Operand& source,
                               const sem::Floating& from,
                               const sem::Boolean& to) {
    // We need temp registers to evaluate if it's a bool or not.
    const auto temp_2_sse = _temp_2_register(from);
    const auto temp_1_int = _temp_1_register(to);
    const auto temp_2_int = _temp_2_register(to);

    // Set the temp sse register to 0.0.
    _xorps(temp_2_sse, temp_2_sse);

    // Compare the source float with 0.0.
    const auto& instruction = (from.size() == Size::QWORD) ? &Generator::_ucomisd : &Generator::_ucomiss;
    (this->*instruction)(temp_2_sse, source);

    // Set the first temp register if it is not equal to zero.
    _setne(temp_1_int);
    // Also, set the second temp register to check if the number is NaN.
    _setp(temp_2_int);
    // After that combine the result to form a result.
    _or(temp_1_int, temp_2_int);

    // Finally, store the calculated result in the result operand.
    _store(temp_1_int, result, to);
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
    _js(large_label);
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
    _setne(temp_1_int);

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

void Generator::visit(il::Call& instruction) {
    auto& [integer, floating, stack, stack_size] = current_resolver().call_frames().at(&instruction);

    const auto result = _load(instruction.result());
    const auto type = instruction.result().type();

    for (const auto& current : integer) {
        _generate_argument(*current);
    }

    for (const auto& current : floating) {
        _generate_argument(*current);
    }

    for (const auto& current : std::views::reverse(stack)) {
        _generate_argument(*current);
    }

    _call(instruction.name());

    if (stack_size != 0) {
        _add(RSP, stack_size);
    }

    const auto return_reg = PreColorer::return_register(type);
    _store(return_reg, result, type);
}

void Generator::visit(il::Return& instruction) {
    const auto value = _load(instruction.value());
    const auto& type = _function->type();
    _store(value, PreColorer::return_register(type), type);
}

void Generator::_generate_argument(il::Argument& argument) {
    const auto result = _load(argument.result());
    const auto source = _load(argument.source());
    const auto type = argument.result().type();

    if (std::holds_alternative<Memory>(result)) {
        _push(source);
    } else {
        _store(source, result, type);
    }
}

void Generator::visit(il::If& instruction) {
    auto condition = _load(instruction.condition());

    // The test instruction only works with reg:imm, mem:imm, reg:reg, mem:reg, thus we simply put the condition in a
    // register if not already available.
    if (!std::holds_alternative<Register>(condition)) {
        condition = _store_temp_1(condition, sem::BOOL_TYPE);
    }

    _test(condition, condition);
    _jnz(instruction.branch());
    _jmp(instruction.next());
}

void Generator::visit(il::Goto& instruction) {
    _jmp(instruction.label());
}

void Generator::visit(il::Store& instruction) {
    const auto result = _load(instruction.result());
    const auto source = _load(instruction.source());
    const auto type = instruction.result().type();
    _store(source, result, type);
}

void Generator::visit(il::Load& instruction) {
    const auto result = _load(instruction.result());
    const auto source = _load(instruction.source());
    const auto type = instruction.result().type();
    _store(source, result, type);
}

void Generator::visit(il::Assign& instruction) {
    const auto result = _load(instruction.result());
    const auto immediate = _load(instruction.value());
    const auto type = instruction.result().type();
    _store(immediate, result, type);
}

Memory Generator::_integral_constant(const Immediate& immediate, const Size size) {
    const auto name = "int" + std::to_string(_constants++);

    std::stringstream value;
    value << immediate;

    const auto directive = (size == Size::QWORD) ? ".quad" : ".long";
    _directive("\t" + name + ": " + directive + "\t" + value.str(), _data);

    return Memory(size, name);
}

std::string Generator::_local_label() {
    return LOCAL_LABEL_PREFIX + std::to_string(_labels++);
}

Operand Generator::_load(const il::Operand& operand) {
    return std::visit(match{
                          [&](const il::Immediate& immediate) -> Operand {
                              // The floating-point values are written in their shortest form that is still read back
                              // exactly (e.g. 1e-07), as std::to_string would only keep six decimal places.
                              if (std::holds_alternative<double>(immediate)) {
                                  const auto name = "float" + std::to_string(_constants++);
                                  const auto value = std::format("{}", std::get<double>(immediate));
                                  _directive("\t" + name + ": .double\t" + value, _data);
                                  return Memory(Size::QWORD, name);
                              }

                              if (std::holds_alternative<float>(immediate)) {
                                  auto name = "float" + std::to_string(_constants++);
                                  const auto value = std::format("{}", std::get<float>(immediate));
                                  _directive("\t" + name + ": .float\t" + value, _data);
                                  return Memory(Size::DWORD, name);
                              }

                              return std::visit([](const auto& value) -> Immediate { return value; }, immediate);
                          },
                          [&](const il::Memory& memory) -> Operand { return current_resolver()[memory]; },
                          [&](const il::Variable& variable) -> Operand { return current_resolver()[variable]; },
                      },
                      operand);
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
    auto reg_base = (std::holds_alternative<sem::Floating>(type) ? Register::Base::XMM10 : Register::Base::R10);
    return { reg_base, type.size() };
}

Register Generator::_store_temp_2(const Operand& source, const sem::Type& type) {
    auto temp = _temp_2_register(type);
    _store(source, temp, type);
    return temp;
}

Register Generator::_temp_2_register(const sem::Type& type) {
    auto reg_base = (std::holds_alternative<sem::Floating>(type) ? Register::Base::XMM11 : Register::Base::R11);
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
    if (_debug_span.has_value()) {
        if (_debug_span->start().row() == span.start().row()) {
            return;
        }
    }

    _directive("\t.loc 1 " + std::to_string(span.start().row() + 1) + " 0", _text);
    _debug_span = span;
}

void Generator::_label(const std::string& name) {
    _text.emplace_back(Label(name));
}

void Generator::_jmp(const std::string& name) {
    _text.emplace_back(Instruction(Instruction::Opcode::JMP, { name }));
}

void Generator::_jnz(const std::string& name) {
    _text.emplace_back(Instruction(Instruction::Opcode::JNZ, { name }));
}

void Generator::_js(const std::string& name) {
    _text.emplace_back(Instruction(Instruction::Opcode::JS, { name }));
}

void Generator::_jae(const std::string& name) {
    _text.emplace_back(Instruction(Instruction::Opcode::JAE, { name }));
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

void Generator::_idiv(const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::IDIV, { source }));
}

void Generator::_udiv(const Operand& source) {
    _text.emplace_back(Instruction(Instruction::Opcode::DIV, { source }));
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

void Generator::_sete(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETE, { destination }));
}

void Generator::_setne(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETNE, { destination }));
}

void Generator::_setg(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETG, { destination }));
}

void Generator::_setge(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETGE, { destination }));
}

void Generator::_seta(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETA, { destination }));
}

void Generator::_setae(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETAE, { destination }));
}

void Generator::_setb(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETB, { destination }));
}

void Generator::_setbe(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETBE, { destination }));
}

void Generator::_setl(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETL, { destination }));
}

void Generator::_setle(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETLE, { destination }));
}

void Generator::_setp(const Operand& destination) {
    _text.emplace_back(Instruction(Instruction::Opcode::SETP, { destination }));
}

void Generator::_enter(uint16_t size) {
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

void Generator::_newline(std::vector<AssemblyItem>& output) {
    _directive("", output);
}

const Resolver& Generator::current_resolver() const {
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
