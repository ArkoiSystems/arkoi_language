#include "arkoi_language/il/verifier.hpp"

#include <algorithm>
#include <format>
#include <ranges>
#include <set>

#include "arkoi_language/utils/diagnostics.hpp"

using namespace arkoi::il;
using namespace arkoi;

static std::string quote_all(const std::set<std::string>& labels) {
    std::string result;
    for (const auto& label : labels) {
        if (!result.empty()) {
            result += ", ";
        }
        result += std::format("'{}'", label);
    }

    return result.empty() ? "nothing" : result;
}

Verifier::Verifier(const Function& function) :
    _function(function) {
    for (const auto& block : _function.block_pool() | std::views::values) {
        _blocks.insert(block.get());
    }
}

Verifier::Violations Verifier::verify() {
    _violations.clear();

    for (const auto* block : _blocks) {
        // Without a terminator it's unknown which edges the block should have.
        if (_verify_terminator(*block)) {
            _verify_edges(*block);
        }

        _verify_predecessors(*block);
        _verify_phis(*block);
        _verify_statuses(*block);
    }

    // The order of the blocks is unspecified, thus sort the violations to keep the output stable.
    std::ranges::sort(_violations);

    return _violations;
}

bool Verifier::_verify_terminator(const BasicBlock& block) {
    const auto& instructions = block.instructions();
    if (instructions.empty() || !instructions.back().is_terminator()) {
        _report(block, "doesn't end with a terminator");
        return false;
    }

    if (std::ranges::count_if(instructions, &Instruction::is_terminator) > 1) {
        _report(block, "has more than one terminator");
    }

    return true;
}

void Verifier::_verify_edges(const BasicBlock& block) {
    std::optional<std::string> next;
    std::optional<std::string> branch;

    const auto& terminator = block.instructions().back();
    if (const auto* goto_instruction = std::get_if<Goto>(&terminator)) {
        next = goto_instruction->label();
    } else if (const auto* if_instruction = std::get_if<If>(&terminator)) {
        next = if_instruction->next();
        branch = if_instruction->branch();
    }

    _verify_edge(block, "next", block.next(), next);
    _verify_edge(block, "branch", block.branch(), branch);
}

void Verifier::_verify_edge(const BasicBlock& block,
                            const std::string& name,
                            const BasicBlock* target,
                            const std::optional<std::string>& label) {
    if (!label) {
        if (target) {
            _report(block, std::format("has a {} edge that its terminator doesn't use", name));
        }
        return;
    }

    const auto entry = _function.block_pool().find(*label);
    if (entry == _function.block_pool().end()) {
        _report(block, std::format("jumps to '{}', which doesn't exist", *label));
        return;
    }

    if (entry->second.get() != target) {
        _report(block, std::format("jumps to '{}', but its {} edge doesn't lead there", *label, name));
        return;
    }

    if (!std::ranges::contains(target->predecessors(), &block)) {
        _report(block, std::format("is missing in the predecessors of '{}'", *label));
    }
}

void Verifier::_verify_predecessors(const BasicBlock& block) {
    for (const auto* predecessor : block.predecessors()) {
        if (!_blocks.contains(predecessor)) {
            _report(block, "has a predecessor that doesn't exist anymore");
        } else if (predecessor->next() != &block && predecessor->branch() != &block) {
            _report(block, std::format("has the predecessor '{}', which has no edge to it", predecessor->label()));
        }
    }
}

void Verifier::_verify_phis(const BasicBlock& block) {
    std::set<std::string> predecessors;
    for (const auto* predecessor : block.predecessors()) {
        if (_blocks.contains(predecessor)) {
            predecessors.insert(predecessor->label());
        }
    }

    for (const auto& instruction : block.instructions()) {
        const auto* phi = std::get_if<Phi>(&instruction);
        if (!phi) {
            continue;
        }

        const auto labels = phi->incoming() | std::views::keys;
        const std::set<std::string> incoming(labels.begin(), labels.end());
        if (incoming == predecessors) {
            continue;
        }

        _report(block,
                std::format("has a phi for '{}' with values from {}, but its predecessors are {}",
                            phi->result().name(),
                            quote_all(incoming),
                            quote_all(predecessors)));
    }
}

void Verifier::_verify_statuses(const BasicBlock& block) {
    const Binary* calculation = nullptr;

    for (const auto& instruction : block.instructions()) {
        // A status keeps the flags, so further statuses of the same calculation can follow it
        const auto* status = std::get_if<Status>(&instruction);
        if (!status) {
            calculation = std::get_if<Binary>(&instruction);
            continue;
        }

        if (calculation && status->belongs_to(*calculation)) {
            continue;
        }

        _report(block,
                std::format("has a status of '{}', which doesn't directly follow its calculation",
                            status->operand().name()));
    }
}

void Verifier::_report(const BasicBlock& block, const std::string& message) {
    _violations.push_back(std::format("Block '{}' {}.", block.label(), message));
}

void il::verify_module([[maybe_unused]] const Module& module, [[maybe_unused]] const std::string& stage) {
#ifdef ENABLE_IL_VERIFIER
    std::string violations;
    for (const auto& function : module) {
        for (const auto& violation : Verifier(function).verify()) {
            if (!violations.empty()) {
                violations += '\n';
            }
            violations += std::format("{}: {}", function.name(), violation);
        }
    }

    if (!violations.empty()) {
        throw utils::InternalError("The IL is invalid after " + stage, violations);
    }
#endif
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
