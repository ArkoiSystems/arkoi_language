#include "arkoi_language/x86_64/allocator.hpp"

#include <algorithm>
#include <ranges>

using namespace arkoi::x86_64;
using namespace arkoi;

PreColoring PreColorer::precolor() {
    ArgumentPlaces parameter_places(CallingConvention::of(_function.convention()));
    for (const auto& parameter : _function.parameters()) {
        _assign(parameter, parameter_places.next(parameter.type()));
    }

    for (auto& block : _function) {
        for (auto& instruction : block) {
            instruction.visit(match{
                [&](const il::Call& call) {
                    ArgumentPlaces argument_places(CallingConvention::of(call.convention()));
                    for (const auto& argument : call.arguments()) {
                        const auto& variable = std::get<il::Variable>(argument);
                        _assign(variable, argument_places.next(variable.type()));
                    }
                },
                [](const auto&) { },
            });
        }
    }

    return {
        .on_stack = std::move(_on_stack),
        .in_registers = std::move(_in_registers),
    };
}

void PreColorer::_assign(const il::Variable& variable, const ArgumentPlace& place) {
    if (const auto* reg = std::get_if<Register::Base>(&place)) {
        _in_registers.insert_or_assign(variable, *reg);
    } else {
        _on_stack.push_back(variable);
    }
}

Mapping RegisterAllocator::allocate() {
    _renumber();
    _build();
    _simplify();
    _select();

    return std::move(_assigned);
}

void RegisterAllocator::_renumber() {
    _liveness_analysis = std::make_shared<il::InstructionLivenessAnalysis>();
    _analysis = il::DataflowAnalysis(_liveness_analysis);
    _analysis.run(_function);
}

void RegisterAllocator::_build() {
    for (const auto& block : _function) {
        for (const auto& instruction : block) {
            for (const auto& def : instruction.defs()) {
                const auto* def_variable = std::get_if<il::Variable>(&def);
                if (!def_variable) {
                    continue;
                }
                _graph.add_node(*def_variable);
            }

            for (const auto& use : instruction.uses()) {
                const auto* use_variable = std::get_if<il::Variable>(&use);
                if (!use_variable) {
                    continue;
                }
                _graph.add_node(*use_variable);
            }
        }
    }

    const auto add_clique = [&](const auto& operands) {
        for (size_t i = 0; i < operands.size(); i++) {
            auto* i_op = std::get_if<il::Variable>(&operands[i]);
            if (!i_op) {
                continue;
            }

            for (size_t j = i + 1; j < operands.size(); j++) {
                auto* j_op = std::get_if<il::Variable>(&operands[j]);
                if (!j_op) {
                    continue;
                }

                _graph.add_edge(*i_op, *j_op);
            }
        }
    };

    for (const auto& [instruction, outs] : _analysis.out()) {
        const auto& defs = instruction->defs();
        const auto& uses = instruction->uses();

        for (const auto& def : defs) {
            const auto* def_variable = std::get_if<il::Variable>(&def);
            if (!def_variable) {
                continue;
            }

            for (const auto& out : outs) {
                const auto* out_variable = std::get_if<il::Variable>(&out);
                if (!out_variable) {
                    continue;
                }
                if (*def_variable == *out_variable) {
                    continue;
                }

                _graph.add_edge(*def_variable, *out_variable);
            }
        }

        add_clique(uses);
        add_clique(defs);
    }

    auto pre_coloring = PreColorer(_function).precolor();

    for (const auto& [variable, color] : pre_coloring.in_registers) {
        _assigned.insert_or_assign(variable, color);
    }

    _on_stack = std::move(pre_coloring.on_stack);
}

void RegisterAllocator::_simplify() {
    auto work_list = _graph.nodes();

    std::unordered_map<il::Variable, size_t> current_degree;
    for (const auto& node : work_list) {
        current_degree[node] = _graph.interferences(node).size();
    }

    for (const auto& variable : std::views::keys(_assigned)) {
        work_list.erase(variable);
    }

    auto compute_k = [&](const il::Variable& variable) {
        if (std::holds_alternative<sem::Floating>(variable.type())) {
            return _convention.floating_caller_saved.size();
        }

        if (_liveness_analysis->live_across_calls().contains(variable)) {
            return _convention.integer_callee_saved.size();
        }

        return _convention.integer_caller_saved.size();
    };

    // For now this spill cost is only calculated on its degree.
    const auto spill_cost = [&](const il::Variable& first, const il::Variable& second) {
        const auto first_size = current_degree[first];
        const auto first_k = compute_k(first);

        const auto second_size = current_degree[second];
        const auto second_k = compute_k(second);

        return (first_size * first_k) < (second_size * second_k);
    };

    const auto remove_node = [&](const il::Variable& node) {
        for (const auto& neighbor : _graph.interferences(node)) {
            if (!current_degree.contains(neighbor)) {
                continue;
            }
            current_degree[neighbor]--;
        }
        work_list.erase(node);
    };

    for (const auto& variable : _on_stack) {
        if (work_list.contains(variable)) {
            remove_node(variable);
        }
    }

    for (const auto& operand : _liveness_analysis->live_across_calls()) {
        const auto* variable = std::get_if<il::Variable>(&operand);
        if (!variable || !work_list.contains(*variable)) {
            continue;
        }

        if (std::holds_alternative<sem::Floating>(variable->type())) {
            remove_node(*variable);
        }
    }

    while (!work_list.empty()) {
        auto candidate =
            std::ranges::find_if(work_list, [&](const auto& node) { return current_degree[node] < compute_k(node); });
        if (candidate == work_list.end()) {
            candidate = std::ranges::max_element(work_list, spill_cost);
        }

        _coloring_order.push_back(*candidate);
        remove_node(*candidate);
    }
}

void RegisterAllocator::_select() {
    while (!_coloring_order.empty()) {
        auto node = _coloring_order.back();
        _coloring_order.pop_back();

        if (_assigned.contains(node)) {
            continue;
        }

        std::unordered_set<Register::Base> taken;
        for (const auto& interference : _graph.interferences(node)) {
            const auto found = _assigned.find(interference);
            if (found == _assigned.end()) {
                continue;
            }

            taken.insert(found->second);
        }

        const auto try_assign = [&](const auto& regs) {
            const auto found = std::ranges::find_if(regs, [&](const auto base) { return !taken.contains(base); });
            if (found != regs.end()) {
                _assigned[node] = *found;
            }
        };

        if (std::holds_alternative<sem::Floating>(node.type())) {
            try_assign(_convention.floating_caller_saved);
        } else if (_liveness_analysis->is_live_across_calls(node)) {
            try_assign(_convention.integer_callee_saved);
        } else {
            try_assign(_convention.integer_caller_saved);
        }
    }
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
