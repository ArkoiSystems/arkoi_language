#pragma once

#include <memory>
#include <string>
#include <vector>

#include "arkoi_language/il/cfg.hpp"

namespace arkoi::opt {
/**
 * @brief The base class of all optimizations and checks.
 *
 * The `PassManager` calls the functions in the order in which it walks through a module. Every one of them returns
 * whether it has changed something.
 */
class Pass {
public:
    virtual ~Pass() = default;

    /** @brief Returns the name of the pass for error messages. */
    [[nodiscard]] virtual std::string name() const = 0;

    /**
     * @brief Called before the functions of a module.
     *
     * @param module The module to optimize.
     * @return True if something was changed.
     */
    virtual bool enter_module(il::Module& module) = 0;

    /**
     * @brief Called after the functions of a module.
     *
     * @param module The module to optimize.
     * @return True if something was changed.
     */
    virtual bool exit_module(il::Module& module) = 0;

    /**
     * @brief Called before the blocks of a function.
     *
     * @param function The function to optimize.
     * @return True if something was changed.
     */
    virtual bool enter_function(il::Function& function) = 0;

    /**
     * @brief Called after the blocks of a function.
     *
     * @param function The function to optimize.
     * @return True if something was changed.
     */
    virtual bool exit_function(il::Function& function) = 0;

    /**
     * @brief Called for every block of a function that can be reached.
     *
     * @param block The block to optimize.
     * @return True if something was changed.
     */
    virtual bool on_block(il::BasicBlock& block) = 0;

    /**
     * @brief Called once for the final result, when none of the passes changes anything anymore.
     *
     * @param module The module, which can't be changed at this point.
     */
    virtual void finish([[maybe_unused]] const il::Module& module) { }
};

/** @brief Runs several passes on a module. */
class PassManager {
public:
    /**
     * @brief Runs all passes in the order in which they were added, and repeats this until none of them changes
     * anything. Every pass can then look at the result once.
     *
     * The module is verified after each pass.
     *
     * @param module The module to optimize.
     */
    void run(il::Module& module) const;

    /**
     * @brief Adds a pass to the end.
     *
     * @tparam Type The type of the pass.
     * @tparam Args The types of the arguments.
     * @param args The arguments for the constructor of the pass.
     */
    template <typename Type, typename... Args>
    void add(Args&&... args);

private:
    std::vector<std::unique_ptr<Pass>> _passes;
};

#include "../../../src/arkoi_language/opt/pass.tpp"
} // namespace arkoi::opt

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
