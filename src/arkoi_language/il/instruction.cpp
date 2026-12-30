#include "arkoi_language/il/instruction.hpp"

#include <utility>

#include "arkoi_language/utils/diagnostics.hpp"

using namespace arkoi::il;
using namespace arkoi;

Binary::Operator Binary::node_to_instruction(const ast::Binary::Operator op) {
    switch (op) {
        case ast::Binary::Operator::Add:
        case ast::Binary::Operator::WrappingAdd: return Operator::Add;
        case ast::Binary::Operator::Sub:
        case ast::Binary::Operator::WrappingSub: return Operator::Sub;
        case ast::Binary::Operator::Mul:
        case ast::Binary::Operator::WrappingMul: return Operator::Mul;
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

bool Binary::is_comparison() const {
    switch (_op) {
        case Operator::Add:
        case Operator::Sub:
        case Operator::Mul:
        case Operator::Div: return false;
        case Operator::GreaterThan:
        case Operator::LessThan:
        case Operator::GreaterEqual:
        case Operator::LessEqual:
        case Operator::Equal:
        case Operator::NotEqual: return true;
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

bool Binary::can_overflow() const {
    const auto is_checked = _op == Operator::Add || _op == Operator::Sub || _op == Operator::Mul;
    return is_checked && std::holds_alternative<sem::Integral>(_op_type);
}

bool Status::belongs_to(const Binary& calculation) const {
    if (calculation.result() != _operand) {
        return false;
    }

    // Further statuses add cases, which -Wswitch then requires here
    // NOLINTNEXTLINE(readability-trivial-switch)
    switch (_kind) {
        case Kind::Overflow: return calculation.can_overflow();
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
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
        std::holds_alternative<Return>(*this) || std::holds_alternative<Unreachable>(*this) ||
        std::holds_alternative<Stop>(*this);
}

std::optional<pretty_diagnostics::Span> Instruction::span() const {
    return std::visit([&](auto& item) { return item.span(); }, *this);
}

std::string_view il::to_string(const Status::Kind kind) {
    // Further statuses add cases, which -Wswitch then requires here
    // NOLINTNEXTLINE(readability-trivial-switch)
    switch (kind) {
        case Status::Kind::Overflow: return "overflow";
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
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

Binary::Operator il::mirror(const Binary::Operator op) {
    switch (op) {
        case Binary::Operator::GreaterThan: return Binary::Operator::LessThan;
        case Binary::Operator::LessThan: return Binary::Operator::GreaterThan;
        case Binary::Operator::GreaterEqual: return Binary::Operator::LessEqual;
        case Binary::Operator::LessEqual: return Binary::Operator::GreaterEqual;
        case Binary::Operator::Equal:
        case Binary::Operator::NotEqual: return op;
        case Binary::Operator::Add:
        case Binary::Operator::Sub:
        case Binary::Operator::Mul:
        case Binary::Operator::Div: throw utils::InternalError("Only a comparison can be mirrored");
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

bool il::holds_if_less(const Binary::Operator op) {
    switch (op) {
        case Binary::Operator::LessThan:
        case Binary::Operator::LessEqual:
        case Binary::Operator::NotEqual: return true;
        case Binary::Operator::GreaterThan:
        case Binary::Operator::GreaterEqual:
        case Binary::Operator::Equal: return false;
        case Binary::Operator::Add:
        case Binary::Operator::Sub:
        case Binary::Operator::Mul:
        case Binary::Operator::Div: throw utils::InternalError("A calculation doesn't hold or fail");
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

std::string_view il::result_name(const Binary::Operator op) {
    switch (op) {
        case Binary::Operator::Add: return "sum";
        case Binary::Operator::Sub: return "difference";
        case Binary::Operator::Mul: return "product";
        case Binary::Operator::Div: return "quotient";
        case Binary::Operator::GreaterThan:
        case Binary::Operator::LessThan:
        case Binary::Operator::GreaterEqual:
        case Binary::Operator::LessEqual:
        case Binary::Operator::Equal:
        case Binary::Operator::NotEqual: throw utils::InternalError("A comparison has no name for its result");
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

std::string il::to_string(const Instruction& instruction) {
    return instruction.visit(match{
        [](const Return& ret) { return std::format("ret {}", ret.value()); },
        [](const Binary& binary) {
            const auto& result = binary.result();
            return std::format("{} @{} = {} @{} {}, {}",
                               result,
                               result.type(),
                               binary.op(),
                               binary.op_type(),
                               binary.left(),
                               binary.right());
        },
        [](const Cast& cast) {
            const auto& result = cast.result();
            return std::format("{} @{} = cast @{} {}", result, result.type(), cast.from(), cast.source());
        },
        [](const Argument& argument) { return std::format("arg @{} {}", argument.source().type(), argument.source()); },
        [](const Call& call) {
            const auto& result = call.result();
            return std::format("{} @{} = call[{}] {}, {}",
                               result,
                               result.type(),
                               call.convention(),
                               call.name(),
                               call.arguments().size());
        },
        [](const Goto& jump) { return std::format("goto {}", jump.label()); },
        [](const Unreachable&) { return std::string("unreachable"); },
        [](const Stop& stop) { return std::format("stop {:?}", stop.message()); },
        [](const Status& status) {
            const auto& result = status.result();
            return std::format("{} @{} = status {} {}", result, result.type(), status.kind(), status.operand());
        },
        [](const If& branch) {
            return std::format("if {} then {} else {}", branch.condition(), branch.branch(), branch.next());
        },
        [](const Alloca& allocation) {
            const auto& result = allocation.result();
            return std::format("{} @{} = alloca", result, result.type());
        },
        [](const Store& store) {
            const auto& result = store.result();
            return std::format("{} @{} = store {}", result, result.type(), store.source());
        },
        [](const Load& load) {
            const auto& result = load.result();
            return std::format("{} @{} = load {}", result, result.type(), load.source());
        },
        [](const Phi& phi) {
            const auto& result = phi.result();
            auto text = std::format("{} @{} = phi [ ", result, result.type());

            for (auto it = phi.incoming().begin(); it != phi.incoming().end(); ++it) {
                const auto& [block, value] = *it;
                text += std::format("{}: {}", block, value);

                if (std::next(it) != phi.incoming().end()) {
                    text += ", ";
                }
            }

            return text + " ]";
        },
        [](const Assign& assign) {
            const auto& result = assign.result();
            return std::format("{} @{} = {}", result, result.type(), assign.value());
        },
        [](const Text& text) {
            const auto& result = text.result();
            return std::format("{} @{} = {:?}", result, result.type(), text.bytes());
        },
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
