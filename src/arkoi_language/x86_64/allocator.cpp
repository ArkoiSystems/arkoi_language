#include "arkoi_language/x86_64/allocator.hpp"

#include <algorithm>
#include <cstddef>
#include <queue>
#include <ranges>
#include <utility>

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/x86_64/requirements.hpp"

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
    _restrict();
    _simplify();
    _select();

    return std::move(_assigned);
}

void RegisterAllocator::_renumber() {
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

void RegisterAllocator::_restrict() {
    for (const auto& node : _graph.nodes()) {
        _allowed.emplace(node, _candidates(node));
    }

    for (const auto& [instruction, outs] : _analysis.out()) {
        const auto requirements = Requirements::of(*instruction);
        if (!requirements.call && requirements.overwritten.empty()) {
            continue;
        }

        const auto remove_overwritten = [&](const il::Operand& operand) {
            const auto* variable = std::get_if<il::Variable>(&operand);
            if (!variable) {
                return;
            }

            // A variable that the calling convention binds to a register can't move to another one
            const auto bound = _assigned.find(*variable);
            if (bound != _assigned.end() && requirements.overwrites(bound->second)) {
                throw utils::InternalError("An instruction overwrites the register of a variable that it still needs");
            }

            std::erase_if(_allowed.at(*variable), [&](const auto base) { return requirements.overwrites(base); });
        };

        // A variable that the instruction defines doesn't live across it
        const auto& defs = instruction->defs();
        for (const auto& out : outs) {
            if (!std::ranges::contains(defs, out)) {
                remove_overwritten(out);
            }
        }

        for (const auto& operand : requirements.read_afterwards) {
            remove_overwritten(operand);
        }
    }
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

    auto compute_k = [&](const il::Variable& variable) { return _allowed.at(variable).size(); };

    // For now this spill cost is only calculated on its degree.
    const auto spill_cost = [&](const il::Variable& first, const il::Variable& second) {
        const auto first_size = current_degree[first];
        const auto first_k = compute_k(first);

        const auto second_size = current_degree[second];
        const auto second_k = compute_k(second);

        return (first_size * first_k) < (second_size * second_k);
    };

    // The registers that a variable has left once all its neighbors got one, which is negative if they can take all
    const auto spare_registers = [&](const il::Variable& variable) {
        return static_cast<std::ptrdiff_t>(compute_k(variable)) - static_cast<std::ptrdiff_t>(current_degree[variable]);
    };

    // A removed neighbor only adds spare registers, so the queue keeps the older entries of a node and skips them
    // later. Equal spare registers are decided by the variable, as the sets of neighbors come in no fixed order.
    using Entry = std::pair<std::ptrdiff_t, il::Variable>;
    std::priority_queue<Entry> queue;

    const auto remove_node = [&](const il::Variable& node) {
        for (const auto& neighbor : _graph.interferences(node)) {
            if (!current_degree.contains(neighbor)) {
                continue;
            }

            current_degree[neighbor]--;
            if (work_list.contains(neighbor)) {
                queue.emplace(spare_registers(neighbor), neighbor);
            }
        }
        work_list.erase(node);
    };

    // A variable without any register that it can get stays on the stack, such as a float that lives across a call
    for (const auto& [variable, allowed] : _allowed) {
        if (allowed.empty() && work_list.contains(variable)) {
            remove_node(variable);
        }
    }

    for (const auto& node : work_list) {
        queue.emplace(spare_registers(node), node);
    }

    while (!work_list.empty()) {
        const auto is_outdated = [&](const Entry& entry) {
            return !work_list.contains(entry.second) || entry.first != spare_registers(entry.second);
        };

        while (is_outdated(queue.top())) {
            queue.pop();
        }

        // The node with the most spare registers is colored last, so the nodes with fewer choices pick their registers
        // first. Until copies are coalesced, this is what keeps values in the registers of their arguments.
        const auto& [spare, variable] = queue.top();
        const auto candidate = (spare > 0) ? variable : *std::ranges::max_element(work_list, spill_cost);

        _coloring_order.push_back(candidate);
        remove_node(candidate);
    }
}

void RegisterAllocator::_select() {
    while (!_coloring_order.empty()) {
        const auto node = _coloring_order.back();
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

        const auto& allowed = _allowed.at(node);
        const auto found = std::ranges::find_if(allowed, [&](const auto base) { return !taken.contains(base); });

        if (found != allowed.end()) {
            _assigned[node] = *found;
        }
    }
}

std::vector<Register::Base> RegisterAllocator::_candidates(const il::Variable& variable) const {
    if (std::ranges::contains(_on_stack, variable)) {
        // A variable that is on the stack doesn't need any register candidates
        return { };
    }

    if (std::holds_alternative<sem::Floating>(variable.type())) {
        auto candidates = std::vector(std::from_range, _convention.floating_caller_saved);
        candidates.append_range(_convention.floating_callee_saved);
        return candidates;
    }

    auto candidates = std::vector(std::from_range, _convention.integer_caller_saved);
    candidates.append_range(_convention.integer_callee_saved);
    return candidates;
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
