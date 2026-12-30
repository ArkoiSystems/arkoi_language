#pragma once

#include <optional>
#include <vector>

#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/sem/type.hpp"
#include "arkoi_language/x86_64/calling_convention.hpp"
#include "arkoi_language/x86_64/operand.hpp"

namespace arkoi::x86_64 {
/**
 * @brief What the generator needs from the register allocator to lower an IL instruction.
 *
 * A value that lives across the instruction can't get a register that the lowering overwrites, and neither can an
 * operand that the lowering still reads afterwards.
 */
struct Requirements final {
    std::optional<const CallingConvention&>
        call;                                 ///< The convention of a call, which overwrites what it doesn't preserve.
    std::vector<Register::Base> overwritten;  ///< The registers that the lowering overwrites itself.
    std::vector<il::Operand> read_afterwards; ///< The operands that the lowering still reads after overwriting them.

    /**
     * @brief Checks if the lowering overwrites a register.
     *
     * @param base The register to check.
     * @return True if the register doesn't keep its value across the instruction.
     */
    [[nodiscard]] bool overwrites(Register::Base base) const;

    /**
     * @brief Determines what the generator needs to lower an instruction.
     *
     * @param instruction The instruction to lower.
     * @return The requirements, which are empty for most instructions.
     */
    [[nodiscard]] static Requirements of(const il::Instruction& instruction);

    /**
     * @brief Returns the registers that an integer calculation is fixed to, as `DIV`, `MUL` and an `IMUL` of 8 bits
     * take the left operand from `A` and put the result there.
     *
     * @param op The operator of the calculation.
     * @param type The integer type of the calculation.
     * @return `A`, and also `D` for more than 8 bits, for a quotient and for a product unless it's signed and wider
     * than 8 bits. None for every other calculation, which works in any register.
     */
    [[nodiscard]] static std::vector<Register::Base> fixed_registers(il::Binary::Operator op, const sem::Type& type);

    /**
     * @brief Checks if an integer product has an `IMUL` of two operands, which calculates in any register.
     *
     * @param type The integer type of the product.
     * @return True if the product is signed, as only then the flags tell whether it fits, and wider than 8 bits, as
     * `IMUL` has no form of two operands for 8 bits.
     */
    [[nodiscard]] static bool has_imul_of_two_operands(const sem::Type& type);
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
