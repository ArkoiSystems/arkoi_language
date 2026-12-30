#pragma once

#include <format>
#include <string>
#include <string_view>
#include <variant>
#include <vector>

#include "arkoi_language/utils/utils.hpp"
#include "arkoi_language/x86_64/operand.hpp"

namespace arkoi::x86_64 {
/** @brief A name for a place in the assembly, which can be the target of a jump or a call. */
class Label final {
public:
    /**
     * @brief Constructs a `Label`.
     *
     * @param name The name of the label.
     */
    explicit Label(std::string name) :
        _name(std::move(name)) { }

    /** @brief Returns the name of the label. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

private:
    std::string _name;
};

/** @brief A line that is written to the assembly as it is, like a directive for the assembler or a comment. */
class Directive final {
public:
    /**
     * @brief Constructs a `Directive`.
     *
     * @param text The text of the line.
     */
    explicit Directive(std::string text) :
        _text(std::move(text)) { }

    /** @brief Returns the text of the line. */
    [[nodiscard]] auto& text(this auto& self) { return self._text; }

private:
    std::string _text;
};

/** @brief A single instruction of the processor. */
class Instruction final {
public:
    /** @brief The supported instructions. */
    enum class Opcode {
        CALL,
        MOV,
        LEA,
        SYSCALL,
        ENTER,
        LEAVE,
        RET,
        UD2,
        ADDSD,
        ADDSS,
        ADD,
        SUBSD,
        SUBSS,
        SUB,
        MULSD,
        MULSS,
        IMUL,
        MUL,
        DIVSD,
        DIVSS,
        IDIV,
        DIV,
        CBW,
        CWD,
        CDQ,
        CQO,
        UCOMISD,
        UCOMISS,
        SETA,
        SETAE,
        CMP,
        SETG,
        SETGE,
        SETB,
        SETBE,
        SETL,
        SETLE,
        CVTSS2SD,
        CVTSD2SS,
        MOVSXD,
        MOVSX,
        MOVZX,
        CVTTSD2SI,
        CVTTSS2SI,
        XORPS,
        SETE,
        SETNE,
        SETNP,
        SETP,
        SETC,
        SETNC,
        SETO,
        SETNO,
        SETS,
        SETNS,
        OR,
        XOR,
        AND,
        SHR,
        BTC,
        CVTSI2SD,
        CVTSI2SS,
        TEST,
        JE,
        JNE,
        JG,
        JGE,
        JL,
        JLE,
        JA,
        JAE,
        JB,
        JBE,
        JO,
        JNO,
        JC,
        JNC,
        JS,
        JNS,
        JP,
        JNP,
        JMP,
        MOVSD,
        MOVSS,
        PUSH,
        POP,
    };

public:
    /**
     * @brief Constructs an `Instruction`.
     *
     * @param opcode What the instruction does.
     * @param operands The operands in the order of the Intel syntax, where the destination comes first.
     */
    Instruction(const Opcode opcode, std::vector<Operand> operands) :
        _operands(std::move(operands)),
        _opcode(opcode) { }

    /** @brief Returns the operands of the instruction. */
    [[nodiscard]] auto& operands(this auto& self) { return self._operands; }

    /** @brief Returns what the instruction does. */
    [[nodiscard]] auto& opcode(this auto& self) { return self._opcode; }

private:
    std::vector<Operand> _operands;
    Opcode _opcode;
};

/** @brief Which flags tell whether a comparison holds or a calculation didn't fit, as `setcc` and `jcc` read them. */
enum class Condition {
    Equal,               ///< Both operands are equal.
    NotEqual,            ///< The operands differ.
    Greater,             ///< The left signed integer is greater.
    GreaterEqual,        ///< The left signed integer is greater or equal.
    Less,                ///< The left signed integer is less.
    LessEqual,           ///< The left signed integer is less or equal.
    Above,               ///< The left unsigned integer or floating-point number is greater.
    AboveEqual,          ///< The left unsigned integer or floating-point number is greater or equal.
    Below,               ///< The left unsigned integer is less.
    BelowEqual,          ///< The left unsigned integer is less or equal.
    Overflow,            ///< A signed result didn't fit, or a product of any sign.
    NoOverflow,          ///< A signed result fit, or a product of any sign.
    Carry,               ///< An unsigned result didn't fit.
    NoCarry,             ///< An unsigned result fit.
    Sign,                ///< The result is negative.
    NoSign,              ///< The result isn't negative.
    Parity,              ///< A comparison of floating-point numbers had NaN.
    NoParity,            ///< A comparison of floating-point numbers had no NaN.
    OrderedEqual,        ///< Both floating-point numbers are equal and not NaN, which needs two flags.
    UnorderedOrNotEqual, ///< The floating-point numbers differ or one is NaN, which needs two flags.
};

/** @brief A single line of the assembly. */
struct AssemblyItem final : std::variant<Label, Directive, Instruction> {
    using variant::variant;
};

/** @brief A whole assembly file, which is the result of the `Generator`. */
struct Assembly final {
    std::vector<AssemblyItem> text;   ///< The lines of the code, which start with `.section .text`.
    std::vector<AssemblyItem> data;   ///< The lines of the constants, which start with `.section .data`.
    std::vector<AssemblyItem> rodata; ///< The lines of the texts, which start with `.section .rodata`, if any.
};

/**
 * @brief Returns a label as the assembly writes it, with a colon at the end.
 *
 * @param label The label to describe.
 * @return The name of the label and the colon (e.g. `L1:`).
 */
std::string to_string(const Label& label);

/**
 * @brief Returns a directive or a comment as the assembly writes it.
 *
 * @param directive The directive to describe.
 * @return The line of the directive, as it was given (e.g. `.section .text`).
 */
std::string_view to_string(const Directive& directive);

/**
 * @brief Returns the mnemonic of an instruction in the Intel syntax.
 *
 * @param opcode The opcode to describe.
 * @return The mnemonic of the instruction (e.g. `mov`).
 */
std::string_view to_string(Instruction::Opcode opcode);

/**
 * @brief Returns the `setcc` that sets its operand to 1 if the condition holds and to 0 otherwise.
 *
 * @param condition The condition, which must be one of a single flag.
 * @return The opcode of the `setcc` (e.g. `SETE` for `Equal`).
 */
Instruction::Opcode set_opcode(Condition condition);

/**
 * @brief Returns the `jcc` that jumps if the condition holds.
 *
 * @param condition The condition, which must be one of a single flag.
 * @return The opcode of the `jcc` (e.g. `JE` for `Equal`).
 */
Instruction::Opcode jump_opcode(Condition condition);

/**
 * @brief Returns the condition that holds exactly if the given one doesn't.
 *
 * @param condition The condition to invert.
 * @return The opposite condition (e.g. `LessEqual` for `Greater`).
 */
Condition invert(Condition condition);

/**
 * @brief Returns an instruction with its operands in the Intel syntax, indented by a tab.
 *
 * @param instruction The instruction to describe.
 * @return The tab, the mnemonic and the operands (e.g. `mov eax, 1` after the tab).
 */
std::string to_string(const Instruction& instruction);

/**
 * @brief Returns a line of the assembly, which is a label, a directive or an instruction.
 *
 * @param item The line to describe.
 * @return The text of the label, directive or instruction, without the line break.
 */
std::string to_string(const AssemblyItem& item);

/**
 * @brief Returns a whole assembly file, with the code in front of the constants.
 *
 * @param assembly The assembly to describe.
 * @return All lines, each one followed by a line break, which is the text that `--emit-asm` writes to a file.
 */
std::string to_string(const Assembly& assembly);
} // namespace arkoi::x86_64

namespace std {
template <>
struct formatter<arkoi::x86_64::Label> : TextFormatter<arkoi::x86_64::Label> { };

template <>
struct formatter<arkoi::x86_64::Directive> : TextFormatter<arkoi::x86_64::Directive> { };

template <>
struct formatter<arkoi::x86_64::Instruction::Opcode> : TextFormatter<arkoi::x86_64::Instruction::Opcode> { };

template <>
struct formatter<arkoi::x86_64::Instruction> : TextFormatter<arkoi::x86_64::Instruction> { };

template <>
struct formatter<arkoi::x86_64::AssemblyItem> : TextFormatter<arkoi::x86_64::AssemblyItem> { };

template <>
struct formatter<arkoi::x86_64::Assembly> : TextFormatter<arkoi::x86_64::Assembly> { };
} // namespace std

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
