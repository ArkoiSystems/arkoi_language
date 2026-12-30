#include "arkoi_language/x86_64/assembly.hpp"

#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::x86_64;
using namespace arkoi;

std::string x86_64::to_string(const Label& label) {
    return std::format("{}:", label.name());
}

std::string_view x86_64::to_string(const Directive& directive) {
    return directive.text();
}

std::string_view x86_64::to_string(Instruction::Opcode opcode) {
    switch (opcode) {
        case Instruction::Opcode::ADD: return "add";
        case Instruction::Opcode::CALL: return "call";
        case Instruction::Opcode::MOV: return "mov";
        case Instruction::Opcode::LEA: return "lea";
        case Instruction::Opcode::SYSCALL: return "syscall";
        case Instruction::Opcode::ENTER: return "enter";
        case Instruction::Opcode::LEAVE: return "leave";
        case Instruction::Opcode::RET: return "ret";
        case Instruction::Opcode::UD2: return "ud2";
        case Instruction::Opcode::ADDSD: return "addsd";
        case Instruction::Opcode::ADDSS: return "addss";
        case Instruction::Opcode::SUBSD: return "subsd";
        case Instruction::Opcode::SUBSS: return "subss";
        case Instruction::Opcode::SUB: return "sub";
        case Instruction::Opcode::MULSD: return "mulsd";
        case Instruction::Opcode::MULSS: return "mulss";
        case Instruction::Opcode::IMUL: return "imul";
        case Instruction::Opcode::MUL: return "mul";
        case Instruction::Opcode::DIVSD: return "divsd";
        case Instruction::Opcode::DIVSS: return "divss";
        case Instruction::Opcode::IDIV: return "idiv";
        case Instruction::Opcode::DIV: return "div";
        case Instruction::Opcode::CBW: return "cbw";
        case Instruction::Opcode::CWD: return "cwd";
        case Instruction::Opcode::CDQ: return "cdq";
        case Instruction::Opcode::CQO: return "cqo";
        case Instruction::Opcode::UCOMISD: return "ucomisd";
        case Instruction::Opcode::UCOMISS: return "ucomiss";
        case Instruction::Opcode::CMP: return "cmp";
        case Instruction::Opcode::SETA: return "seta";
        case Instruction::Opcode::SETAE: return "setae";
        case Instruction::Opcode::SETG: return "setg";
        case Instruction::Opcode::SETGE: return "setge";
        case Instruction::Opcode::SETB: return "setb";
        case Instruction::Opcode::SETBE: return "setbe";
        case Instruction::Opcode::SETL: return "setl";
        case Instruction::Opcode::SETLE: return "setle";
        case Instruction::Opcode::CVTSS2SD: return "cvtss2sd";
        case Instruction::Opcode::CVTSD2SS: return "cvtsd2ss";
        case Instruction::Opcode::MOVSXD: return "movsxd";
        case Instruction::Opcode::MOVSX: return "movsx";
        case Instruction::Opcode::MOVZX: return "movzx";
        case Instruction::Opcode::CVTTSD2SI: return "cvttsd2si";
        case Instruction::Opcode::CVTTSS2SI: return "cvttss2si";
        case Instruction::Opcode::XORPS: return "xorps";
        case Instruction::Opcode::SETE: return "sete";
        case Instruction::Opcode::SETNE: return "setne";
        case Instruction::Opcode::SETNP: return "setnp";
        case Instruction::Opcode::SETP: return "setp";
        case Instruction::Opcode::SETC: return "setc";
        case Instruction::Opcode::SETNC: return "setnc";
        case Instruction::Opcode::SETO: return "seto";
        case Instruction::Opcode::SETNO: return "setno";
        case Instruction::Opcode::SETS: return "sets";
        case Instruction::Opcode::SETNS: return "setns";
        case Instruction::Opcode::OR: return "or";
        case Instruction::Opcode::XOR: return "xor";
        case Instruction::Opcode::AND: return "and";
        case Instruction::Opcode::SHR: return "shr";
        case Instruction::Opcode::BTC: return "btc";
        case Instruction::Opcode::CVTSI2SD: return "cvtsi2sd";
        case Instruction::Opcode::CVTSI2SS: return "cvtsi2ss";
        case Instruction::Opcode::TEST: return "test";
        case Instruction::Opcode::JE: return "je";
        case Instruction::Opcode::JNE: return "jne";
        case Instruction::Opcode::JG: return "jg";
        case Instruction::Opcode::JGE: return "jge";
        case Instruction::Opcode::JL: return "jl";
        case Instruction::Opcode::JLE: return "jle";
        case Instruction::Opcode::JA: return "ja";
        case Instruction::Opcode::JAE: return "jae";
        case Instruction::Opcode::JB: return "jb";
        case Instruction::Opcode::JBE: return "jbe";
        case Instruction::Opcode::JO: return "jo";
        case Instruction::Opcode::JNO: return "jno";
        case Instruction::Opcode::JC: return "jc";
        case Instruction::Opcode::JNC: return "jnc";
        case Instruction::Opcode::JS: return "js";
        case Instruction::Opcode::JNS: return "jns";
        case Instruction::Opcode::JP: return "jp";
        case Instruction::Opcode::JNP: return "jnp";
        case Instruction::Opcode::JMP: return "jmp";
        case Instruction::Opcode::MOVSD: return "movsd";
        case Instruction::Opcode::MOVSS: return "movss";
        case Instruction::Opcode::PUSH: return "push";
        case Instruction::Opcode::POP: return "pop";
    }

    std::unreachable();
}

Instruction::Opcode x86_64::set_opcode(const Condition condition) {
    switch (condition) {
        case Condition::Equal: return Instruction::Opcode::SETE;
        case Condition::NotEqual: return Instruction::Opcode::SETNE;
        case Condition::Greater: return Instruction::Opcode::SETG;
        case Condition::GreaterEqual: return Instruction::Opcode::SETGE;
        case Condition::Less: return Instruction::Opcode::SETL;
        case Condition::LessEqual: return Instruction::Opcode::SETLE;
        case Condition::Above: return Instruction::Opcode::SETA;
        case Condition::AboveEqual: return Instruction::Opcode::SETAE;
        case Condition::Below: return Instruction::Opcode::SETB;
        case Condition::BelowEqual: return Instruction::Opcode::SETBE;
        case Condition::Overflow: return Instruction::Opcode::SETO;
        case Condition::NoOverflow: return Instruction::Opcode::SETNO;
        case Condition::Carry: return Instruction::Opcode::SETC;
        case Condition::NoCarry: return Instruction::Opcode::SETNC;
        case Condition::Sign: return Instruction::Opcode::SETS;
        case Condition::NoSign: return Instruction::Opcode::SETNS;
        case Condition::Parity: return Instruction::Opcode::SETP;
        case Condition::NoParity: return Instruction::Opcode::SETNP;
        case Condition::OrderedEqual:
        case Condition::UnorderedOrNotEqual: throw utils::InternalError("A condition of two flags has no single setcc");
    }

    std::unreachable();
}

Instruction::Opcode x86_64::jump_opcode(const Condition condition) {
    switch (condition) {
        case Condition::Equal: return Instruction::Opcode::JE;
        case Condition::NotEqual: return Instruction::Opcode::JNE;
        case Condition::Greater: return Instruction::Opcode::JG;
        case Condition::GreaterEqual: return Instruction::Opcode::JGE;
        case Condition::Less: return Instruction::Opcode::JL;
        case Condition::LessEqual: return Instruction::Opcode::JLE;
        case Condition::Above: return Instruction::Opcode::JA;
        case Condition::AboveEqual: return Instruction::Opcode::JAE;
        case Condition::Below: return Instruction::Opcode::JB;
        case Condition::BelowEqual: return Instruction::Opcode::JBE;
        case Condition::Overflow: return Instruction::Opcode::JO;
        case Condition::NoOverflow: return Instruction::Opcode::JNO;
        case Condition::Carry: return Instruction::Opcode::JC;
        case Condition::NoCarry: return Instruction::Opcode::JNC;
        case Condition::Sign: return Instruction::Opcode::JS;
        case Condition::NoSign: return Instruction::Opcode::JNS;
        case Condition::Parity: return Instruction::Opcode::JP;
        case Condition::NoParity: return Instruction::Opcode::JNP;
        case Condition::OrderedEqual:
        case Condition::UnorderedOrNotEqual: throw utils::InternalError("A condition of two flags has no single jcc");
    }

    std::unreachable();
}

Condition x86_64::invert(const Condition condition) {
    switch (condition) {
        case Condition::Equal: return Condition::NotEqual;
        case Condition::NotEqual: return Condition::Equal;
        case Condition::Greater: return Condition::LessEqual;
        case Condition::GreaterEqual: return Condition::Less;
        case Condition::Less: return Condition::GreaterEqual;
        case Condition::LessEqual: return Condition::Greater;
        case Condition::Above: return Condition::BelowEqual;
        case Condition::AboveEqual: return Condition::Below;
        case Condition::Below: return Condition::AboveEqual;
        case Condition::BelowEqual: return Condition::Above;
        case Condition::Overflow: return Condition::NoOverflow;
        case Condition::NoOverflow: return Condition::Overflow;
        case Condition::Carry: return Condition::NoCarry;
        case Condition::NoCarry: return Condition::Carry;
        case Condition::Sign: return Condition::NoSign;
        case Condition::NoSign: return Condition::Sign;
        case Condition::Parity: return Condition::NoParity;
        case Condition::NoParity: return Condition::Parity;
        case Condition::OrderedEqual: return Condition::UnorderedOrNotEqual;
        case Condition::UnorderedOrNotEqual: return Condition::OrderedEqual;
    }

    std::unreachable();
}

std::string x86_64::to_string(const Instruction& instruction) {
    auto text = std::format("\t{}", instruction.opcode());
    for (size_t index = 0; index < instruction.operands().size(); index++) {
        const auto* separator = index == 0 ? " " : ", ";
        text += std::format("{}{}", separator, instruction.operands()[index]);
    }

    return text;
}

std::string x86_64::to_string(const AssemblyItem& item) {
    return std::visit([](const auto& value) { return std::format("{}", value); }, item);
}

std::string x86_64::to_string(const Assembly& assembly) {
    std::string text;

    for (const auto* section : { &assembly.text, &assembly.data, &assembly.rodata }) {
        for (const auto& item : *section) {
            text += std::format("{}\n", item);
        }
    }

    return text;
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
