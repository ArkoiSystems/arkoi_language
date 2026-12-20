#pragma once

#include <variant>
#include <vector>

#include "arkoi_language/x86_64/operand.hpp"

namespace arkoi::x86_64 {
/** @brief A name for a place in the assembly, which can be the target of a jump or a call. */
class Label {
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
class Directive {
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
class Instruction {
public:
    /** @brief The supported instructions. */
    enum class Opcode {
        CALL,
        MOV,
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
        DIVSD,
        DIVSS,
        IDIV,
        DIV,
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
        OR,
        XOR,
        AND,
        SHR,
        BTC,
        CVTSI2SD,
        CVTSI2SS,
        TEST,
        JNZ,
        JS,
        JAE,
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

/** @brief A single line of the assembly. */
struct AssemblyItem final : std::variant<Label, Directive, Instruction> {
    using variant::variant;
};

/**
 * @brief Prints a label with a colon.
 *
 * @param os The stream to print to.
 * @param label The label to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Label& label);

/**
 * @brief Prints the text of a directive.
 *
 * @param os The stream to print to.
 * @param directive The directive to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Directive& directive);

/**
 * @brief Prints the name of an instruction.
 *
 * @param os The stream to print to.
 * @param opcode The name to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Instruction::Opcode& opcode);

/**
 * @brief Prints an instruction with its operands in the Intel syntax.
 *
 * @param os The stream to print to.
 * @param instruction The instruction to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Instruction& instruction);

/**
 * @brief Prints a line of the assembly.
 *
 * @param os The stream to print to.
 * @param item The line to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const AssemblyItem& item);
} // namespace arkoi::x86_64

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
