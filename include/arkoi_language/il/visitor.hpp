#pragma once

namespace arkoi::il {
class BasicBlock;
class Unreachable;
class Argument;
class Function;
class Module;
class Binary;
class Return;
class Alloca;
class Assign;
class Store;
class Load;
class Cast;
class Call;
class Goto;
class Phi;
class If;

/**
 * @brief The base class of everything that processes the intermediate language.
 *
 * A module, function, block or instruction calls the `visit()` of its own type from its `accept()`. The visitor decides
 * whether it visits the functions, blocks and instructions inside.
 */
class Visitor {
public:
    virtual ~Visitor() = default;

    /** @brief Visits a module. */
    virtual void visit(Module& module) = 0;

    /** @brief Visits a function. */
    virtual void visit(Function& function) = 0;

    /** @brief Visits a block. */
    virtual void visit(BasicBlock& block) = 0;

    /** @brief Visits a return from the function. */
    virtual void visit(Return& instruction) = 0;

    /** @brief Visits an operation with two operands. */
    virtual void visit(Binary& instruction) = 0;

    /** @brief Visits a conversion to another type. */
    virtual void visit(Cast& instruction) = 0;

    /** @brief Visits the argument of a call. */
    virtual void visit(Argument& argument) = 0;

    /** @brief Visits a function call. */
    virtual void visit(Call& instruction) = 0;

    /** @brief Visits a conditional jump. */
    virtual void visit(If& instruction) = 0;

    /** @brief Visits an unconditional jump. */
    virtual void visit(Goto& instruction) = 0;

    /** @brief Visits the end of a function that is never reached. */
    virtual void visit(Unreachable& instruction) = 0;

    /** @brief Visits a reservation of memory on the stack. */
    virtual void visit(Alloca& instruction) = 0;

    /** @brief Visits a write to the memory. */
    virtual void visit(Store& instruction) = 0;

    /** @brief Visits a read from the memory. */
    virtual void visit(Load& instruction) = 0;

    /** @brief Visits a selection between the values of several predecessors. */
    virtual void visit(Phi& instruction) = 0;

    /** @brief Visits an assignment to a variable. */
    virtual void visit(Assign& instruction) = 0;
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
