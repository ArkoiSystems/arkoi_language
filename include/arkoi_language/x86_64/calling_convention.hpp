#pragma once

#include <optional>
#include <span>

#include "arkoi_language/sem/type.hpp"
#include "arkoi_language/x86_64/operand.hpp"

namespace arkoi::x86_64 {
/**
 * @brief The rules for calling a function, which the caller and the called function must both follow.
 *
 * A called function has to restore the callee-saved registers before it returns, while it can overwrite all others. The
 * lists only contain the registers that the `RegisterAllocator` can use.
 */
struct CallingConvention {
    std::span<const Register::Base> integer_arguments;
    std::span<const Register::Base> floating_arguments;

    std::span<const Register::Base> integer_callee_saved;
    std::span<const Register::Base> integer_caller_saved;
    std::span<const Register::Base> floating_caller_saved;

    Register::Base integer_result;
    Register::Base floating_result;

    /**
     * @brief Returns the register that contains the result of a function.
     *
     * @param type The return type of the function.
     * @return The register with the size of the type.
     */
    [[nodiscard]] Register result_register(const sem::Type& type) const;
};

/** @brief The calling convention of C on Linux, which is defined by the System V ABI. */
extern const CallingConvention C_CONVENTION;

/** @brief Determines the registers of a function's arguments one after another. */
class ArgumentRegisters {
public:
    /**
     * @brief Constructs `ArgumentRegisters`, where all registers are still free.
     *
     * @param convention The calling convention of the function.
     */
    explicit ArgumentRegisters(const CallingConvention& convention) :
        _convention(convention) { }

    /**
     * @brief Returns the register of the next argument, which is then no longer free.
     *
     * @param type The type of the argument.
     * @return The register, or std::nullopt if the argument is passed on the stack.
     */
    [[nodiscard]] std::optional<Register::Base> next(const sem::Type& type);

private:
    const CallingConvention& _convention;

    size_t _floating{ };
    size_t _integer{ };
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
