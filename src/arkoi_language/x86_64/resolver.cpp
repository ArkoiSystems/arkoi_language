#include "arkoi_language/x86_64/resolver.hpp"

#include <algorithm>

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/utils.hpp"
#include "arkoi_language/x86_64/allocator.hpp"
#include "arkoi_language/x86_64/calling_convention.hpp"

using namespace arkoi::x86_64;
using namespace arkoi;

// The return address and the old value of RBP are between RBP and the parameters on the stack.
static constexpr int64_t PARAMETERS_OFFSET = 16;

static size_t align_stack(const size_t size, const size_t alignment) {
    return (size + alignment - 1) / alignment * alignment;
}

void Resolver::run(const Mapping& mapping) {
    for (const auto& [variable, reg_base] : mapping) {
        auto reg = Register(reg_base, variable.type().size());
        _mappings.insert_or_assign(variable, reg);

        if (std::ranges::contains(_function_convention.integer_callee_saved, reg_base)) {
            _saved_registers.insert(reg_base);
        }
    }

    _function.accept(*this);
}

Operand Resolver::operator[](const il::Operand& operand) const {
    return operand.visit(match{
        [&](const il::Variable& variable) -> Operand { return _mappings.at(variable); },
        [&](const il::Memory& memory) -> Operand { return _mappings.at(memory); },
        [&](const il::Immediate& immediate) -> Operand {
            return std::visit([](const auto& value) -> Immediate { return value; }, immediate);
        },
    });
}

size_t Resolver::stack_size() const {
    size_t locals_size = 0;

    for (const auto& local : _locals) {
        locals_size += size_to_bytes(local.type().size());
    }

    // The registers are saved below the locals, so both together must be aligned.
    const auto saved_size = _saved_registers.size() * size_to_bytes(Size::QWORD);
    return align_stack(locals_size + saved_size, _function_convention.stack_alignment) - saved_size;
}

void Resolver::visit(il::Module&) {
    throw utils::InternalError("The resolver can't visit a module");
}

void Resolver::visit(il::Function& function) {
    // --- Phase 1: Create the mappings ---

    ArgumentPlaces parameter_places(_function_convention);
    for (const auto& parameter : function.parameters()) {
        const auto& type = parameter.type();
        const auto place = parameter_places.next(type);

        if (const auto* offset = std::get_if<StackOffset>(&place)) {
            const auto displacement = PARAMETERS_OFFSET + static_cast<int64_t>(offset->value);
            _mappings.insert_or_assign(parameter, Memory(type.size(), RBP, displacement));
        }
    }

    // Iterate over each block and their corresponding instructions
    // to map operands to their mapped x86_64 equivalent.
    for (auto& block : function) {
        block.accept(*this);
    }

    // --- Phase 2: Transform the remaining locals to be stored on the stack ---

    _needs_frame =
        !function.is_leaf() || parameter_places.stack_size() != 0 || stack_size() > _function_convention.redzone_size;
    const auto stack_reg = _needs_frame ? RBP : RSP;

    int64_t local_offset = 0;
    for (const auto& local : _locals) {
        const auto size = local.type().size();
        local_offset -= static_cast<int64_t>(size_to_bytes(size));

        _mappings.insert_or_assign(local, Memory(size, stack_reg, local_offset));
    }
}

void Resolver::visit(il::BasicBlock& block) {
    for (auto& instruction : block) {
        instruction.accept(*this);
    }
}

void Resolver::visit(il::Binary& instruction) {
    _add_local(instruction.result());
}

void Resolver::visit(il::Cast& instruction) {
    _add_local(instruction.result());
}

void Resolver::visit(il::Argument& argument) {
    _current_arguments.push_back(&argument);
}

void Resolver::visit(il::Call& instruction) {
    const auto& call_convention = CallingConvention::of(instruction.convention());

    ArgumentPlaces argument_places(call_convention);
    for (const auto* argument : _current_arguments) {
        const auto& result = argument->result();
        const auto place = argument_places.next(result.type());

        if (const auto* offset = std::get_if<StackOffset>(&place)) {
            const auto displacement = static_cast<int64_t>(offset->value);
            _mappings.insert_or_assign(result, Memory(result.type().size(), RSP, displacement));
        }
    }

    _call_frames[&instruction] = {
        .arguments = std::move(_current_arguments),
        .stack_size = align_stack(argument_places.stack_size(), call_convention.stack_alignment),
    };
    _current_arguments.clear();

    _add_local(instruction.result());
}

void Resolver::visit(il::Alloca& instruction) {
    _add_local(instruction.result());
}

void Resolver::visit(il::Load& instruction) {
    _add_local(instruction.result());
}

void Resolver::visit(il::Phi& instruction) {
    _add_local(instruction.result());
}

void Resolver::visit(il::Assign& instruction) {
    _add_local(instruction.result());
}

void Resolver::_add_local(const il::Operand& operand) {
    if (_mappings.contains(operand)) {
        return;
    }

    _locals.insert(operand);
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
