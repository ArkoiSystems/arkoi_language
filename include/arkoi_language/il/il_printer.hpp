#pragma once

#include <sstream>

#include "arkoi_language/il/visitor.hpp"

namespace arkoi::il {
/** @brief Prints the intermediate language as text. */
class ILPrinter final : public Visitor {
public:
    /**
     * @brief Constructs an `ILPrinter`.
     *
     * @param output The stream to print to.
     */
    explicit ILPrinter(std::ostream& output) :
        _output(output) { }

    /** @brief Prints all functions of the module. */
    void visit(Module& module) override;

    /** @brief Prints the signature and all blocks that can be reached. */
    void visit(Function& function) override;

    /** @brief Prints the label and all instructions of the block. */
    void visit(BasicBlock& block) override;

    /** @brief Prints a return (e.g. `ret $01.0`). */
    void visit(Return& instruction) override;

    /** @brief Prints an operation (e.g. `$03.0 @s32 = add @s32 $01.0, $02.0`). */
    void visit(Binary& instruction) override;

    /** @brief Prints a conversion (e.g. `$02.0 @s64 = cast @s32 $01.0`). */
    void visit(Cast& instruction) override;

    /** @brief Prints an argument (e.g. `arg @s32 $01.0`). */
    void visit(Argument& argument) override;

    /** @brief Prints a call with the number of its arguments (e.g. `$02.0 @s32 = call foo, 1`). */
    void visit(Call& instruction) override;

    /** @brief Prints an unconditional jump (e.g. `goto L1`). */
    void visit(Goto& instruction) override;

    /** @brief Prints `unreachable`. */
    void visit(Unreachable& instruction) override;

    /** @brief Prints a conditional jump (e.g. `if $01.0 then L1 else L2`). */
    void visit(If& instruction) override;

    /** @brief Prints a reservation of memory (e.g. `%01 @s32 = alloca`). */
    void visit(Alloca& instruction) override;

    /** @brief Prints a write to the memory (e.g. `%01 @s32 = store $02.0`). */
    void visit(Store& instruction) override;

    /** @brief Prints a read from the memory (e.g. `$02.0 @s32 = load %01`). */
    void visit(Load& instruction) override;

    /** @brief Prints a selection (e.g. `$01.2 @s32 = phi [ L1: $01.0, L2: $01.1 ]`). */
    void visit(Phi& instruction) override;

    /** @brief Prints an assignment (e.g. `$01.0 @s32 = 1`). */
    void visit(Assign& instruction) override;

private:
    std::ostream& _output;
};
} // namespace arkoi::il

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
