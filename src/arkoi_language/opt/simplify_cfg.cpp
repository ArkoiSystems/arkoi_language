#include "arkoi_language/opt/simplify_cfg.hpp"

#include <algorithm>
#include <cassert>
#include <ranges>
#include <vector>

using namespace arkoi::opt;
using namespace arkoi;

// The phi instructions of a block refer to its predecessors by their labels, thus they must be updated whenever one of
// the predecessors is replaced by others.
static void replace_phi_predecessor(il::BasicBlock& block,
                                    const std::string& old_label,
                                    const il::BasicBlock::Predecessors& replacements) {
    for (auto& instruction : block.instructions()) {
        auto* phi = std::get_if<il::Phi>(&instruction);
        if (!phi) {
            continue;
        }

        auto& incoming = phi->incoming();
        const auto entry = incoming.extract(old_label);
        if (entry.empty()) {
            continue;
        }

        for (const auto* replacement : replacements) {
            incoming.insert_or_assign(replacement->label(), entry.mapped());
        }
    }
}

static void remove_phi_predecessor(il::BasicBlock& block, const std::string& label) {
    for (auto& instruction : block.instructions()) {
        auto* phi = std::get_if<il::Phi>(&instruction);
        if (!phi) {
            continue;
        }

        auto& incoming = phi->incoming();
        incoming.erase(label);

        // There is nothing left to select, and the block can now be merged into its only predecessor.
        if (incoming.size() == 1) {
            instruction = il::Assign(phi->result(), incoming.begin()->second, phi->span());
        }
    }
}

bool SimplifyCFG::on_block(il::BasicBlock& block) {
    auto& terminator = block.instructions().back();

    const auto* if_instruction = std::get_if<il::If>(&terminator);
    if (!if_instruction) {
        return false;
    }

    const auto* immediate = std::get_if<il::Immediate>(&if_instruction->condition());
    if (!immediate) {
        return false;
    }

    const auto condition = std::get<bool>(*immediate);
    auto* target = condition ? block.branch() : block.next();
    auto* skipped = condition ? block.next() : block.branch();

    terminator = il::Goto(target->label(), terminator.span());

    // Both edges are removed first, as they could lead to the same block.
    block.set_branch(nullptr);
    block.set_next(nullptr);
    block.set_next(target);

    if (skipped != target) {
        remove_phi_predecessor(*skipped, block.label());
    }

    return true;
}

bool SimplifyCFG::_remove_unreachable_blocks(il::Function& function) {
    const auto reachable = il::BlockTraversal::build(function.entry()).indices;

    std::vector<il::BasicBlock*> unreachable;
    for (const auto& block : function.block_pool() | std::views::values) {
        if (!reachable.contains(block.get()) && block.get() != function.exit()) {
            unreachable.push_back(block.get());
        }
    }

    // The blocks can lead to each other, so all edges must be removed before the first block.
    for (auto* block : unreachable) {
        for (auto* successor : { block->next(), block->branch() }) {
            if (successor) {
                remove_phi_predecessor(*successor, block->label());
            }
        }

        block->set_next(nullptr);
        block->set_branch(nullptr);
    }

    for (auto* block : unreachable) {
        // Don't remove the block inside of the assert, as release builds don't evaluate it.
        [[maybe_unused]] const auto removed = function.remove(block);
        assert(removed);
    }

    return !unreachable.empty();
}

bool SimplifyCFG::exit_function(il::Function& function) {
    if (_remove_unreachable_blocks(function)) {
        return true;
    }

    for (auto& block : function) {
        // The entry block can consist of a single goto as well, but the function always needs it.
        if (&block == function.entry()) {
            continue;
        }

        if (_remove_proxy_block(block) || _merge_block(function, block)) {
            // Don't remove the block inside of the assert, as release builds don't evaluate it.
            [[maybe_unused]] const auto removed = function.remove(&block);
            assert(removed);
            return true;
        }
    }

    return false;
}

bool SimplifyCFG::_remove_proxy_block(il::BasicBlock& block) {
    if (!_is_proxy_block(block)) {
        return false;
    }

    auto* target_block = block.next();

    // Connecting a predecessor with the target block removes it from the predecessors of the current block, thus
    // iterate over a copy of them.
    const auto predecessors = block.predecessors();
    replace_phi_predecessor(*target_block, block.label(), predecessors);

    // Every predecessor jumps to the target directly. This leaves the current block without predecessors, which is
    // required to remove it from the function.
    for (auto* predecessor : predecessors) {
        predecessor->replace_successor(block, *target_block);
    }

    return true;
}

bool SimplifyCFG::_is_proxy_block(il::BasicBlock& block) {
    if (block.instructions().size() != 1) {
        return false;
    }
    if (!std::holds_alternative<il::Goto>(block.instructions().front())) {
        return false;
    }

    // An endless loop without a body jumps to itself, so its predecessors can't skip it.
    if (block.next() == &block) {
        return false;
    }

    // The copies of the phis go in front of the jump of each predecessor, which an if would run on both of its paths.
    // That's wrong if the other path still reads the old value, such as an if in a loop that jumps back to its start.
    const auto target_has_phis =
        std::ranges::any_of(block.next()->instructions(), [](const il::Instruction& instruction) {
            return std::holds_alternative<il::Phi>(instruction);
        });

    return std::ranges::all_of(block.predecessors(), [&](const il::BasicBlock* predecessor) {
        assert(!predecessor->instructions().empty());

        const auto& last_instruction = predecessor->instructions().back();
        const auto jumps = std::holds_alternative<il::Goto>(last_instruction);
        const auto branches = std::holds_alternative<il::If>(last_instruction) && !target_has_phis;
        return jumps || branches;
    });
}

bool SimplifyCFG::_merge_block(il::Function& function, il::BasicBlock& block) {
    if (!_is_simple_block(block)) {
        return false;
    }

    auto* predecessor = *block.predecessors().begin();
    auto& instructions = predecessor->instructions();

    // Remove the goto instruction
    instructions.pop_back();

    // Move all the instructions from the current block to the predecessor
    instructions.insert(instructions.end(),
                        std::make_move_iterator(block.instructions().begin()),
                        std::make_move_iterator(block.instructions().end()));

    // Link the predecessor with the current next block. This leaves the current block without predecessors, which is
    // required to remove it from the function.
    auto* target_block = block.next();
    predecessor->set_next(target_block);
    if (target_block) {
        replace_phi_predecessor(*target_block, block.label(), { predecessor });
    }

    // In case of merging a basic block with the exit block of a function, the exit block must be set to the
    // predecessor.
    if (&block == function.exit()) {
        function.set_exit(predecessor);
    }

    return true;
}

bool SimplifyCFG::_is_simple_block(const il::BasicBlock& block) {
    if (block.branch()) {
        return false;
    }
    if (block.predecessors().size() != 1) {
        return false;
    }

    auto* predecessor = *block.predecessors().begin();
    assert(!predecessor->instructions().empty());

    const auto& instruction = predecessor->instructions().back();
    return std::holds_alternative<il::Goto>(instruction);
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
