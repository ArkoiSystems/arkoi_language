#pragma once

#include <unordered_map>

#include "allocator.hpp"
#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/utils/ordered_set.hpp"
#include "arkoi_language/x86_64/operand.hpp"

namespace arkoi::x86_64 {
/**
 * @brief The arguments of a call, grouped by how the calling convention passes them.
 *
 * The first arguments use the registers for integers (`RDI`, `RSI`, `RDX`, `RCX`, `R8` and `R9`) or floating-point
 * numbers (`XMM0` to `XMM7`). The others are passed on the stack, where `stack_size` is the number of bytes that they
 * need.
 */
struct CallFrame {
    std::vector<il::Argument*> integer;
    std::vector<il::Argument*> floating;
    std::vector<il::Argument*> stack;
    size_t stack_size{ 0 };
};

/**
 * @brief Determines for every operand of a function in which register or at which place on the stack it's stored.
 *
 * The operands without a register get a place on the stack. If the function never calls another one and needs at most
 * `REDZONE_SIZE` bytes, it uses the memory below the stack pointer, which doesn't have to be reserved.
 */
class Resolver final : il::Visitor {
public:
    static constexpr size_t REDZONE_SIZE = 128;

public:
    /**
     * @brief Determines the places of all operands.
     *
     * @param function The function that contains the operands.
     * @param mapping The registers of the `RegisterAllocator`.
     */
    void run(il::Function& function, const Mapping& mapping);

    /** @brief Returns the place of every operand. */
    [[nodiscard]] auto& mappings(this auto& self) { return self._mappings; }

    /**
     * @brief Returns the place of an operand.
     *
     * @param operand The operand, which must be a constant or belong to the function.
     * @return The register, the place on the stack or the constant itself.
     */
    [[nodiscard]] Operand operator[](const il::Operand& operand) const;

    /** @brief Returns the number of bytes that the function needs on the stack, rounded up by `align_size()`. */
    [[nodiscard]] size_t stack_size() const;

    /** @brief Returns the arguments of every call in the function. */
    [[nodiscard]] auto& call_frames(this auto& self) { return self._call_frames; }

    /**
     * @brief Rounds a size up to a multiple of 16, as the calling convention requires for the stack.
     *
     * @param input The number of bytes.
     * @return The rounded number of bytes.
     */
    [[nodiscard]] static size_t align_size(size_t input);

private:
    /**
     * @brief Throws an error, as only a single function can be resolved.
     *
     * @throws utils::InternalError Always.
     */
    void visit([[maybe_unused]] il::Module& module) override;

    /** @brief Visits all blocks, then assigns a place on the stack to the operands without a register. */
    void visit(il::Function& function) override;

    /** @brief Visits all instructions of the block. */
    void visit(il::BasicBlock& block) override;

    /** @brief Adds the result to the operands that need a place. */
    void visit(il::Binary& instruction) override;

    /** @brief Adds the result to the operands that need a place. */
    void visit(il::Cast& instruction) override;

    /** @brief Does nothing, as the instruction has no result. */
    void visit([[maybe_unused]] il::Return& instruction) override { }

    /** @brief Adds the argument to the current call, where it uses a register if there is one left. */
    void visit(il::Argument& argument) override;

    /** @brief Adds the result to the operands that need a place, and completes the arguments of the call. */
    void visit(il::Call& instruction) override;

    /** @brief Does nothing, as the instruction has no result. */
    void visit([[maybe_unused]] il::If& instruction) override { }

    /** @brief Does nothing, as the instruction has no result. */
    void visit([[maybe_unused]] il::Goto& instruction) override { }

    /** @brief Adds the reserved memory to the operands that need a place. */
    void visit(il::Alloca& instruction) override;

    /** @brief Does nothing, as the memory already gets its place from the `il::Alloca`. */
    void visit([[maybe_unused]] il::Store& instruction) override { }

    /** @brief Adds the result to the operands that need a place. */
    void visit(il::Load& instruction) override;

    /** @brief Adds the result to the operands that need a place. */
    void visit(il::Phi& instruction) override;

    /** @brief Adds the result to the operands that need a place. */
    void visit(il::Assign& instruction) override;

    /**
     * @brief Adds an operand that needs a place on the stack, unless it already has one or a register.
     *
     * @param operand The operand to add.
     */
    void _add_local(const il::Operand& operand);

    /**
     * @brief Assigns a place in the memory to a variable, unless it already has one or a register.
     *
     * @param variable The variable.
     * @param memory The place of the variable.
     */
    void _add_memory(const il::Variable& variable, const Memory& memory);

private:
    std::unordered_map<il::Operand, Operand> _mappings;
    OrderedSet<il::Operand> _locals;

    std::unordered_map<il::Call*, CallFrame> _call_frames;
    CallFrame _current_call_frame;
};
} // namespace arkoi::x86_64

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
