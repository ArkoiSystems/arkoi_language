#include "arkoi_language/opt/copy_propagation.hpp"

#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::opt;
using namespace arkoi;

bool CopyPropagation::enter_function(il::Function& function) {
    _function_copy_map.clear();
    _phi_results.clear();

    const auto& parameters = function.parameters();
    _parameters = { parameters.begin(), parameters.end() };

    for (const auto& block : function) {
        for (const auto& instruction : block) {
            if (const auto* phi = std::get_if<il::Phi>(&instruction)) {
                _phi_results.insert(phi->result());
            }
        }
    }

    return false;
}

bool CopyPropagation::on_block(il::BasicBlock& block) {
    bool changed = false;

    _block_copy_map.clear();

    for (auto& instruction : block.instructions()) {
        if (auto* assign = std::get_if<il::Assign>(&instruction)) {
            const auto* source_variable = std::get_if<il::Variable>(&assign->value());
            if (!source_variable) {
                continue;
            }

            // The register allocator can place the copy freely, while the parameter is bound to its argument register.
            if (_parameters.contains(*source_variable)) {
                continue;
            }

            il::Variable resolved_variable = *source_variable;
            if (_propagate(resolved_variable)) {
                assign->set_value(resolved_variable);
                changed = true;
            }

            // A phi result is assigned again at the end of every predecessor, which a later block could see
            auto& copies = _phi_results.contains(resolved_variable) ? _block_copy_map : _function_copy_map;
            copies.insert_or_assign(assign->result(), resolved_variable);
        } else {
            changed |= _propagate(instruction);
        }
    }

    return changed;
}

bool CopyPropagation::_propagate(il::Instruction& target) {
    auto propagated = false;

    target.visit(match{
        [&](il::Binary& instruction) {
            propagated |= _propagate(instruction.left());
            propagated |= _propagate(instruction.right());
        },
        [&](il::Return& instruction) { propagated |= _propagate(instruction.value()); },
        [&](il::Cast& instruction) { propagated |= _propagate(instruction.source()); },
        [&](il::If& instruction) { propagated |= _propagate(instruction.condition()); },
        [&](il::Store& instruction) { propagated |= _propagate(instruction.source()); },
        [&](il::Argument& instruction) { propagated |= _propagate(instruction.source()); },
        [&](il::Assign& instruction) { propagated |= _propagate(instruction.value()); },
        [&](il::Call& instruction) {
            for (auto& argument : instruction.arguments()) {
                propagated |= _propagate(argument);
            }
        },
        [&](il::Phi& instruction) {
            for (auto& variable : instruction.incoming() | std::views::values) {
                propagated |= _propagate(variable);
            }
        },
        [&](il::Text&) { },
        [&](il::Alloca&) { },
        [&](il::Load&) { },
        [&](il::Goto&) { },
        [&](il::Unreachable&) { },
        [&](il::Stop&) { },
        [&](il::Status&) { },
    });

    return propagated;
}

bool CopyPropagation::_propagate(il::Operand& operand) {
    auto* variable = std::get_if<il::Variable>(&operand);
    if (!variable) {
        return false;
    }
    return _propagate(*variable);
}

bool CopyPropagation::_propagate(il::Variable& variable) {
    for (const auto* copies : { &_function_copy_map, &_block_copy_map }) {
        const auto result = copies->find(variable);
        if (result != copies->end()) {
            variable = result->second;
            return true;
        }
    }

    return false;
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
