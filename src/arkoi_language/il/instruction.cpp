#include "arkoi_language/il/instruction.hpp"

using namespace arkoi::il;
using namespace arkoi;

Binary::Operator Binary::node_to_instruction(const ast::Binary::Operator op) {
    switch (op) {
        case ast::Binary::Operator::Add: return Operator::Add;
        case ast::Binary::Operator::Sub: return Operator::Sub;
        case ast::Binary::Operator::Mul: return Operator::Mul;
        case ast::Binary::Operator::Div: return Operator::Div;
        case ast::Binary::Operator::GreaterThan: return Operator::GreaterThan;
        case ast::Binary::Operator::LessThan: return Operator::LessThan;
        case ast::Binary::Operator::GreaterEqual: return Operator::GreaterEqual;
        case ast::Binary::Operator::LessEqual: return Operator::LessEqual;
        case ast::Binary::Operator::Equal: return Operator::Equal;
        case ast::Binary::Operator::NotEqual: return Operator::NotEqual;
        case ast::Binary::Operator::And:
        case ast::Binary::Operator::Or: break;
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

void Instruction::accept(Visitor& visitor) {
    std::visit([&](auto& item) { item.accept(visitor); }, *this);
}

std::vector<Operand> Instruction::defs() const {
    return std::visit([&](auto& item) { return item.defs(); }, *this);
}

std::vector<Operand> Instruction::uses() const {
    return std::visit([&](auto& item) { return item.uses(); }, *this);
}

bool Instruction::is_constant() const {
    return std::visit([&](auto& item) { return item.is_constant(); }, *this);
}

bool Instruction::is_terminator() const {
    return std::holds_alternative<Goto>(*this) || std::holds_alternative<If>(*this) ||
        std::holds_alternative<Return>(*this) || std::holds_alternative<Unreachable>(*this);
}

std::optional<pretty_diagnostics::Span> Instruction::span() const {
    return std::visit([&](auto& item) { return item.span(); }, *this);
}

std::string_view il::to_string(Binary::Operator op) {
    switch (op) {
        case Binary::Operator::Add: return "add";
        case Binary::Operator::Sub: return "sub";
        case Binary::Operator::Mul: return "mul";
        case Binary::Operator::Div: return "div";
        case Binary::Operator::LessThan: return "lth";
        case Binary::Operator::GreaterThan: return "gth";
        case Binary::Operator::GreaterEqual: return "goe";
        case Binary::Operator::LessEqual: return "loe";
        case Binary::Operator::Equal: return "equ";
        case Binary::Operator::NotEqual: return "neq";
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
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
