#pragma once

#include <format>
#include <functional>
#include <memory>
#include <optional>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/sem/calling_convention.hpp"
#include "arkoi_language/utils/ordered_set.hpp"
#include "arkoi_language/utils/utils.hpp"

namespace arkoi::il {
class Function;

/**
 * @brief A list of instructions that are always executed from the first to the last one.
 *
 * The last instruction determines which blocks can follow. These are the edges of the Control Flow Graph (CFG).
 */
class BasicBlock final {
public:
    using Predecessors = OrderedSet<BasicBlock*>;
    using Instructions = std::vector<Instruction>;

public:
    /**
     * @brief Constructs an empty `BasicBlock`.
     *
     * @param label The label of the block, which must be unique in the function.
     */
    explicit BasicBlock(std::string label) :
        _label(std::move(label)) { }


    /**
     * @brief Adds an instruction to the end of the block.
     *
     * @tparam Type The type of the instruction.
     * @tparam Args The types of the arguments.
     * @param args The arguments for the constructor of the instruction.
     * @return The new instruction, which is only valid until another one is added.
     */
    template <typename Type, typename... Args>
    Instruction& emplace_back(Args&&... args);

    /** @brief Returns the label of the block. */
    [[nodiscard]] auto& label(this auto& self) { return self._label; }

    /** @brief Returns the block that follows if the condition of an `If` is true, or nullptr if there is none. */
    [[nodiscard]] auto* branch(this auto& self) { return self._branch; }

    /** @brief Sets the block that follows if the condition of an `If` is true, and updates the predecessors. */
    void set_branch(BasicBlock* target);

    /**
     * @brief Returns the block that follows a `Goto` or an `If` with a false condition, or nullptr if there is none.
     */
    [[nodiscard]] auto* next(this auto& self) { return self._next; }

    /** @brief Sets the block that follows a `Goto` or an `If` with a false condition, and updates the predecessors. */
    void set_next(BasicBlock* target);

    /**
     * @brief Lets the `Goto` or `If` at the end of the block jump to another block instead of one of its successors.
     *
     * An `If` whose edges then lead to the same block becomes a `Goto`, as its condition doesn't decide anything.
     *
     * @param old The successor that isn't jumped to anymore.
     * @param replacement The block that is jumped to instead.
     */
    void replace_successor(const BasicBlock& old, BasicBlock& replacement);

    /**
     * @brief Adds a block that can be executed before this one.
     *
     * `set_next()` and `set_branch()` already do this for their target.
     *
     * @param predecessor The block to add.
     */
    void add_predecessor(BasicBlock* predecessor) { _predecessors.insert(predecessor); }

    /**
     * @brief Removes a block that can't be executed before this one anymore.
     *
     * `set_next()` and `set_branch()` already do this for their old target.
     *
     * @param predecessor The block to remove.
     */
    void remove_predecessor(BasicBlock* predecessor) { _predecessors.erase(predecessor); }

    /** @brief Returns all blocks that can be executed before this one. */
    [[nodiscard]] auto& predecessors(this auto& self) { return self._predecessors; }

    /** @brief Returns the instructions of the block. */
    [[nodiscard]] auto& instructions(this auto& self) { return self._instructions; }

    /** @brief Returns an iterator to the first instruction. */
    [[nodiscard]] auto begin(this auto& self) { return self._instructions.begin(); }

    /** @brief Returns the iterator behind the last instruction. */
    [[nodiscard]] auto end(this auto& self) { return self._instructions.end(); }

private:
    Instructions _instructions;
    std::string _label;

    BasicBlock* _branch{ nullptr };
    BasicBlock* _next{ nullptr };
    Predecessors _predecessors;
};

/** @brief Determines the order in which a depth-first search visits the blocks of a function. */
class BlockTraversal final {
public:
    /** @brief The orders of a depth-first search. */
    enum class DFSOrder {
        PreOrder,         ///< A block comes before the ones that follow it.
        ReversePreOrder,  ///< The reversed `PreOrder`.
        PostOrder,        ///< A block comes after the ones that follow it.
        ReversePostOrder, ///< The reversed `PostOrder`.
    };

    /** @brief The visited blocks in their order, and the index of each block in it. */
    struct BlockOrder {
        using Indices = std::unordered_map<BasicBlock*, size_t>;
        Indices indices;

        using Blocks = std::vector<BasicBlock*>;
        Blocks blocks;
    };

public:
    /**
     * @brief Visits all blocks that can be reached from another one.
     *
     * @param start The block to start at.
     * @param order The order of the result.
     * @return The reachable blocks, which are empty if there is no block to start at.
     */
    static BlockOrder build(BasicBlock* start, DFSOrder order = DFSOrder::PreOrder);

private:
    /**
     * @brief Visits a block and everything that can be reached from it, where `next()` comes before `branch()`.
     *
     * @param current The block to visit.
     * @param order The order of the search. A reverse order is handled like the normal one, as `build()` reverses the
     * result.
     * @param visited The blocks that are already visited.
     * @param blocks Receives the blocks in their order.
     */
    static void _dfs(BasicBlock* current,
                     DFSOrder order,
                     std::unordered_set<BasicBlock*>& visited,
                     std::vector<BasicBlock*>& blocks);
};

/**
 * @brief Calculates which blocks dominate others, using the algorithm of Cooper, Harvey and Kennedy.
 *
 * A block dominates another one if every path from the entry to the other block leads through it.
 */
class DominatorTree final {
public:
    /** @brief Every block with its dominance frontier. */
    using Frontiers = std::unordered_map<BasicBlock*, std::unordered_set<BasicBlock*>>;

    /** @brief Every block with its immediate dominator. */
    using Immediates = std::unordered_map<BasicBlock*, BasicBlock*>;

public:
    /**
     * @brief Searches the immediate dominator of every reachable block, which is the closest of its dominators.
     *
     * @param function The function to analyze.
     * @return The immediate dominators, where the one of the entry is nullptr.
     */
    static Immediates compute_immediates(const Function& function);

    /**
     * @brief Searches the dominance frontier of every reachable block.
     *
     * These are the first blocks on all paths that the block doesn't dominate anymore, thus where a value of it can
     * meet another one.
     *
     * @param function The function to analyze.
     * @return The dominance frontiers.
     */
    static Frontiers compute_frontiers(const Function& function);

private:
    /**
     * @brief Searches the closest block that dominates two others.
     *
     * @param u The first block.
     * @param v The second block.
     * @param immediates The immediate dominators that are known so far.
     * @param rpo_indices The indices of the blocks in the reverse post-order.
     * @return The closest common dominator.
     */
    static BasicBlock* _intersect(BasicBlock* u,
                                  BasicBlock* v,
                                  const Immediates& immediates,
                                  const BlockTraversal::BlockOrder::Indices& rpo_indices);
};

/**
 * @brief Iterates over the reachable blocks of a function in pre-order.
 *
 * The order is determined once at the start, so later changes of the edges have no effect on it.
 *
 * @tparam Block The type of the blocks, which is `const BasicBlock` for a function that can't be changed.
 */
template <typename Block>
class BlockIterator final {
public:
    using iterator_category = std::random_access_iterator_tag;
    using value_type = Block;
    using reference = value_type&;
    using pointer = value_type*;

public:
    /**
     * @brief Constructs an iterator to the entry of a function.
     *
     * @param function The function to iterate over, or nullptr for the end iterator.
     */
    explicit BlockIterator(const Function* function);

    /** @brief Returns the current block, which doesn't exist at the end. */
    [[nodiscard]] reference operator*() const { return *_current; }

    /** @brief Returns a pointer to the current block, which is nullptr at the end. */
    [[nodiscard]] pointer operator->() const { return _current; }

    /**
     * @brief Moves to the next block, or does nothing at the end.
     *
     * @return This iterator.
     */
    BlockIterator& operator++();

    /**
     * @brief Moves to the next block, or does nothing at the end.
     *
     * @return A copy of the iterator before the move.
     */
    BlockIterator operator++(int);

    /**
     * @brief Moves to the previous block, or does nothing at the first one.
     *
     * @return This iterator.
     */
    BlockIterator& operator--();

    /**
     * @brief Moves to the previous block, or does nothing at the first one.
     *
     * @return A copy of the iterator before the move.
     */
    BlockIterator operator--(int);

    /**
     * @brief Returns a block behind the current one.
     *
     * @param index The distance to the current block, which must not lead behind the last one.
     * @return The block.
     */
    reference operator[](size_t index) const;

    /**
     * @brief Calculates the distance between two iterators of the same function.
     *
     * @param other The iterator to subtract.
     * @return The number of blocks between them, which is negative if the other iterator is further.
     */
    ptrdiff_t operator-(const BlockIterator& other) const;

    /**
     * @brief Checks if two iterators are at the same block, where all end iterators are equal.
     *
     * @param left The first iterator.
     * @param right The second iterator.
     * @return True if the iterators are equal.
     */
    friend bool operator==(const BlockIterator& left, const BlockIterator& right) {
        return left._current == right._current;
    }

    /**
     * @brief Checks if two iterators are at different blocks.
     *
     * @param left The first iterator.
     * @param right The second iterator.
     * @return True if the iterators differ.
     */
    friend bool operator!=(const BlockIterator& left, const BlockIterator& right) { return !(left == right); }

private:
    std::vector<BasicBlock*> _blocks;

    pointer _current{ nullptr };
    size_t _index{ };
};

/** @brief A function, which consists of blocks with a single entry and a single exit. */
class Function final {
public:
    /**
     * @brief Constructs a `Function`, where the labels of the entry and the exit are derived from its name.
     *
     * @param name The name of the function.
     * @param parameters The parameters of the function.
     * @param type The return type of the function.
     * @param convention The calling convention of the function.
     */
    Function(const std::string& name,
             std::vector<Variable> parameters,
             const sem::Type& type,
             sem::CallingConvention convention);

    /**
     * @brief Constructs a `Function` with an empty entry and an empty exit, which aren't connected yet.
     *
     * @param name The name of the function.
     * @param parameters The parameters of the function.
     * @param type The return type of the function.
     * @param convention The calling convention of the function.
     * @param entry_label The label of the entry.
     * @param exit_label The label of the exit.
     */
    Function(std::string name,
             std::vector<Variable> parameters,
             sem::Type type,
             sem::CallingConvention convention,
             const std::string& entry_label,
             const std::string& exit_label);


    /**
     * @brief Adds an empty block to the function.
     *
     * @param label The label of the block, which must not be used by another one.
     * @return The new block.
     */
    BasicBlock* emplace_back(const std::string& label);

    /** @brief Returns whether the function never calls another one, where only reachable blocks count. */
    [[nodiscard]] bool is_leaf();

    /**
     * @brief Counts how often the instructions of the reachable blocks read each operand.
     *
     * @return The number of reads of every operand that is read at least once.
     */
    [[nodiscard]] std::unordered_map<Operand, size_t> use_counts() const;

    /**
     * @brief Removes a block with its outgoing edges and deletes it.
     *
     * @param target The block to remove, which must not have any predecessors left.
     * @return True if the block was a part of the function.
     */
    [[nodiscard]] bool remove(BasicBlock* target);

    /** @brief Returns the name of the function. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

    /** @brief Returns the return type of the function. */
    [[nodiscard]] auto& type(this auto& self) { return self._type; }

    /** @brief Returns the calling convention of the function. */
    [[nodiscard]] auto& convention(this auto& self) { return self._convention; }

    /** @brief Returns the block that is executed first. */
    [[nodiscard]] auto* entry(this auto& self) { return self._entry; }

    /** @brief Returns the block that is executed last. */
    [[nodiscard]] auto* exit(this auto& self) { return self._exit; }

    /** @brief Sets the block that is executed last. */
    void set_exit(BasicBlock* exit) { _exit = exit; }

    /** @brief Returns all blocks by their label, including the ones that can't be reached. */
    [[nodiscard]] auto& block_pool(this auto& self) { return self._block_pool; }

    /** @brief Returns the parameters of the function. */
    [[nodiscard]] auto& parameters(this auto& self) { return self._parameters; }

    /**
     * @brief Returns the signature as the IL writes it, which `to_string()` puts in front of the blocks.
     *
     * @return The convention, the name, the parameters and the return type (e.g. `fun[c] add($a.0 @s32) @s32`).
     */
    [[nodiscard]] std::string signature() const;

    /**
     * @brief Returns the blocks in the order that the iteration visits them, which starts with the entry.
     *
     * @return The reachable blocks, in the pre-order of a depth-first search that follows the next edge first.
     */
    [[nodiscard]] std::vector<BasicBlock*> blocks() const;

    /** @brief Returns an iterator to the entry, which only visits the reachable blocks. */
    [[nodiscard]] BlockIterator<BasicBlock> begin() { return BlockIterator<BasicBlock>(this); }

    /** @brief Returns an iterator to the entry, which only visits the reachable blocks and can't change them. */
    [[nodiscard]] BlockIterator<const BasicBlock> begin() const { return BlockIterator<const BasicBlock>(this); }

    /** @brief Returns the iterator behind the last block. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] BlockIterator<BasicBlock> end() { return BlockIterator<BasicBlock>(nullptr); }

    /** @brief Returns the iterator behind the last block, for a function that can't be changed. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] BlockIterator<const BasicBlock> end() const { return BlockIterator<const BasicBlock>(nullptr); }

private:
    sem::CallingConvention _convention;
    std::vector<Variable> _parameters;
    std::string _name;
    sem::Type _type;

    std::unordered_map<std::string, std::shared_ptr<BasicBlock>> _block_pool;
    BasicBlock* _entry;
    BasicBlock* _exit;
};

/** @brief All functions of a source. */
class Module final {
public:
    using Functions = std::vector<Function>;

public:
    Module() = default;


    /**
     * @brief Adds a function to the module.
     *
     * @tparam Args The types of the arguments.
     * @param args The arguments for the constructor of the function.
     * @return The new function, which is only valid until another one is added.
     */
    template <typename... Args>
    Function& emplace_back(Args&&... args);

    /** @brief Returns the function that starts the program, if the module contains it. */
    [[nodiscard]] std::optional<const Function&> main() const;

    /** @brief Returns an iterator to the first function. */
    [[nodiscard]] auto begin(this auto& self) { return self._functions.begin(); }

    /** @brief Returns the iterator behind the last function. */
    [[nodiscard]] auto end(this auto& self) { return self._functions.end(); }

private:
    Functions _functions;
};

/**
 * @brief Returns a block as the IL writes it, with its label and its instructions.
 *
 * @param block The block to describe.
 * @return The label and one indented line for each instruction (e.g. `L1:` and `  goto L2`), without a line break at
 * the end.
 */
std::string to_string(const BasicBlock& block);

/**
 * @brief Returns a function as the IL writes it, with its signature and all blocks that can be reached.
 *
 * @param function The function to describe.
 * @return The signature and the blocks in pre-order (e.g. `fun[c] main() @s32:` and the block `L0:`), without a line
 * break at the end.
 */
std::string to_string(const Function& function);

/**
 * @brief Returns a module as the IL writes it, which is the text that `--emit-il` writes to a file.
 *
 * @param module The module to describe.
 * @return All functions, each one followed by an empty line.
 */
std::string to_string(const Module& module);

#include "arkoi_language/il/cfg.tpp"
} // namespace arkoi::il

namespace std {
template <>
struct formatter<arkoi::il::BasicBlock> : TextFormatter<arkoi::il::BasicBlock> { };

template <>
struct formatter<arkoi::il::Function> : TextFormatter<arkoi::il::Function> { };

template <>
struct formatter<arkoi::il::Module> : TextFormatter<arkoi::il::Module> { };
} // namespace std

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
