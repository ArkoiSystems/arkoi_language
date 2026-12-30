#include "arkoi_language/il/cfg.hpp"

#include <algorithm>
#include <cassert>
#include <format>
#include <ranges>
#include <utility>

using namespace arkoi::il;
using namespace arkoi;

void BasicBlock::set_branch(BasicBlock* target) {
    if (_branch == target) {
        return;
    }

    if (_branch) {
        _branch->remove_predecessor(this);
    }

    _branch = target;

    if (_branch) {
        _branch->add_predecessor(this);
    }
}

void BasicBlock::set_next(BasicBlock* target) {
    if (_next == target) {
        return;
    }

    if (_next) {
        _next->remove_predecessor(this);
    }

    _next = target;

    if (_next) {
        _next->add_predecessor(this);
    }
}

void BasicBlock::replace_successor(const BasicBlock& old, BasicBlock& replacement) {
    auto* branch = (_branch == &old) ? &replacement : _branch;
    auto* next = (_next == &old) ? &replacement : _next;

    // Both edges are removed first, as they could lead to the same block
    set_branch(nullptr);
    set_next(nullptr);

    auto& terminator = _instructions.back();
    if (std::holds_alternative<Goto>(terminator) || branch == next) {
        terminator = Goto(next->label(), terminator.span());
        set_next(next);
        return;
    }

    const auto condition = std::get<If>(terminator).condition();
    terminator = If(condition, next->label(), branch->label(), terminator.span());
    set_branch(branch);
    set_next(next);
}

BlockTraversal::BlockOrder BlockTraversal::build(BasicBlock* start, const DFSOrder order) {
    BlockOrder block_order{ };
    if (!start) {
        return block_order;
    }

    std::unordered_set<BasicBlock*> visited;
    _dfs(start, order, visited, block_order.blocks);

    if (order == DFSOrder::ReversePostOrder || order == DFSOrder::ReversePreOrder) {
        std::ranges::reverse(block_order.blocks);
    }

    for (size_t index = 0; index < block_order.blocks.size(); index++) {
        auto* block = block_order.blocks[index];
        block_order.indices[block] = index;
    }

    return block_order;
}

void BlockTraversal::_dfs(BasicBlock* current,
                          const DFSOrder order,
                          std::unordered_set<BasicBlock*>& visited,
                          std::vector<BasicBlock*>& blocks) {
    if (!current || visited.contains(current)) {
        return;
    }

    visited.insert(current);

    if (order == DFSOrder::PreOrder || order == DFSOrder::ReversePreOrder) {
        blocks.push_back(current);
    }

    if (current->next()) {
        _dfs(current->next(), order, visited, blocks);
    }
    if (current->branch()) {
        _dfs(current->branch(), order, visited, blocks);
    }

    if (order == DFSOrder::PostOrder || order == DFSOrder::ReversePostOrder) {
        blocks.push_back(current);
    }
}

DominatorTree::Immediates DominatorTree::compute_immediates(const Function& function) {
    Immediates immediates{ };
    if (!function.entry()) {
        return immediates;
    }

    auto [indices, blocks] = BlockTraversal::build(function.entry(), BlockTraversal::DFSOrder::ReversePostOrder);

    for (auto* block : blocks) {
        immediates[block] = nullptr;
    }
    immediates[function.entry()] = function.entry();

    bool changed = true;
    while (changed) {
        changed = false;

        for (size_t index = 1; index < blocks.size(); index++) {
            auto* current = blocks[index];

            BasicBlock* dominator = nullptr;
            for (auto* predecessor : current->predecessors()) {
                if (immediates.at(predecessor)) {
                    dominator = predecessor;
                    break;
                }
            }

            if (!dominator) {
                continue;
            }

            for (auto* predecessor : current->predecessors()) {
                if (immediates.at(predecessor)) {
                    dominator = _intersect(predecessor, dominator, immediates, indices);
                }
            }

            if (immediates[current] != dominator) {
                immediates[current] = dominator;
                changed = true;
            }
        }
    }

    immediates[function.entry()] = nullptr;

    return immediates;
}

DominatorTree::Frontiers DominatorTree::compute_frontiers(const Function& function) {
    Frontiers frontiers{ };
    if (!function.entry()) {
        return frontiers;
    }

    auto immediates = compute_immediates(function);
    for (auto* block : immediates | std::views::keys) {
        frontiers[block] = { };
    }

    for (auto* block : immediates | std::views::keys) {
        if (block->predecessors().size() >= 2) {
            for (auto* predecessor : block->predecessors()) {
                auto* runner = predecessor;
                while (runner && runner != immediates.at(block)) {
                    frontiers[runner].insert(block);
                    runner = immediates.at(runner);
                }
            }
        }
    }

    return frontiers;
}

BasicBlock* DominatorTree::_intersect(BasicBlock* u,
                                      BasicBlock* v,
                                      const Immediates& immediates,
                                      const BlockTraversal::BlockOrder::Indices& rpo_indices) {
    while (u != v) {
        while (rpo_indices.at(u) > rpo_indices.at(v)) {
            u = immediates.at(u);
        }

        while (rpo_indices.at(v) > rpo_indices.at(u)) {
            v = immediates.at(v);
        }
    }

    return u;
}

template <typename Block>
BlockIterator<Block>::BlockIterator(const Function* function) :
    _function(function) {
    if (!_function || !_function->entry()) {
        return;
    }

    _order = BlockTraversal::build(_function->entry(), BlockTraversal::DFSOrder::PreOrder);
    if (!_order.blocks.empty()) {
        _current = _order.blocks[_index];
    }
}

template <typename Block>
BlockIterator<Block>& BlockIterator<Block>::operator++() {
    if (!_current) {
        return *this;
    }

    _index++;
    if (_index < _order.blocks.size()) {
        _current = _order.blocks[_index];
    } else {
        _current = nullptr;
    }

    return *this;
}

template <typename Block>
BlockIterator<Block> BlockIterator<Block>::operator++(int) {
    BlockIterator temp = *this;
    std::ignore = ++(*this);
    return temp;
}

template <typename Block>
BlockIterator<Block>& BlockIterator<Block>::operator--() {
    if (_index > 0) {
        _index--;
        _current = _order.blocks[_index];
    }

    return *this;
}

template <typename Block>
BlockIterator<Block> BlockIterator<Block>::operator--(int) {
    BlockIterator temp = *this;
    std::ignore = --(*this);
    return temp;
}

template <typename Block>
Block& BlockIterator<Block>::operator[](const size_t index) const {
    return *_order.blocks[_index + index];
}

template <typename Block>
ptrdiff_t BlockIterator<Block>::operator-(const BlockIterator& other) const {
    return static_cast<ptrdiff_t>(_index) - static_cast<ptrdiff_t>(other._index);
}

template class arkoi::il::BlockIterator<BasicBlock>;
template class arkoi::il::BlockIterator<const BasicBlock>;

Function::Function(const std::string& name,
                   std::vector<Variable> parameters,
                   const sem::Type& type,
                   sem::CallingConvention convention) :
    Function(name, std::move(parameters), type, convention, name + "_entry", name + "_exit") { }

Function::Function(std::string name,
                   std::vector<Variable> parameters,
                   sem::Type type,
                   sem::CallingConvention convention,
                   const std::string& entry_label,
                   const std::string& exit_label) :
    _convention(convention),
    _parameters(std::move(parameters)),
    _name(std::move(name)),
    _type(std::move(type)) {
    _entry = emplace_back(entry_label);
    _exit = emplace_back(exit_label);
}

BasicBlock* Function::emplace_back(const std::string& label) {
    auto block = std::make_shared<BasicBlock>(label);
    _block_pool.emplace(label, block);
    return block.get();
}

bool Function::is_leaf() {
    for (const auto& block : *this) {
        for (const auto& instruction : block) {
            if (std::holds_alternative<Call>(instruction)) {
                return false;
            }
        }
    }

    return true;
}

std::unordered_map<Operand, size_t> Function::use_counts() const {
    std::unordered_map<Operand, size_t> counts;

    for (const auto& block : *this) {
        for (const auto& instruction : block) {
            for (const auto& use : instruction.uses()) {
                counts[use]++;
            }
        }
    }

    return counts;
}

bool Function::remove(BasicBlock* target) {
    assert(target->predecessors().empty());

    target->set_branch(nullptr);
    target->set_next(nullptr);

    return _block_pool.erase(target->label());
}

std::optional<const Function&> Module::main() const {
    const auto found =
        std::ranges::find_if(_functions, [](const auto& function) { return function.name() == sem::MAIN_FUNCTION; });
    if (found == _functions.end()) {
        return std::nullopt;
    }

    return *found;
}

std::string Function::signature() const {
    auto text = std::format("fun[{}] {}(", _convention, _name);

    for (size_t index = 0; index < _parameters.size(); index++) {
        const auto& parameter = _parameters[index];
        text += std::format("{} @{}", parameter, parameter.type());

        if (index != _parameters.size() - 1) {
            text += ", ";
        }
    }

    return text + std::format(") @{}", _type);
}

std::string il::to_string(const BasicBlock& block) {
    auto text = std::format("{}:", block.label());

    for (const auto& instruction : block.instructions()) {
        text += std::format("\n  {}", instruction);
    }

    return text;
}

std::string il::to_string(const Function& function) {
    auto text = std::format("{}:", function.signature());

    for (const auto& block : function) {
        text += std::format("\n{}", block);
    }

    return text;
}

std::string il::to_string(const Module& module) {
    std::string text;

    for (const auto& function : module) {
        text += std::format("{}\n\n", function);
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
