#include "arkoi_language/x86_64/requirements.hpp"

#include <algorithm>
#include <utility>

#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::x86_64;
using namespace arkoi;

bool Requirements::overwrites(const Register::Base base) const {
    if (call && !call->preserves(base)) {
        return true;
    }

    return std::ranges::contains(overwritten, base);
}

Requirements Requirements::of(const il::Instruction& instruction) {
    return instruction.visit(match{
        [](const il::Call& call) {
            return Requirements{
                .call = CallingConvention::of(call.convention()),
                .overwritten = { },
                .read_afterwards = { },
            };
        },
        [](const il::Binary& binary) {
            const auto& type = binary.op_type();

            // SSE calculates with floats in any registers so no specific requirements needed.
            if (std::holds_alternative<sem::Floating>(type)) {
                return Requirements{ };
            }

            auto overwritten = fixed_registers(binary.op(), type);
            if (overwritten.empty()) {
                return Requirements{ };
            }

            // The left operand is moved into A first, but the right one is read after both registers are overwritten
            return Requirements{
                .call = std::nullopt,
                .overwritten = std::move(overwritten),
                .read_afterwards = { binary.right() },
            };
        },
        [](const auto&) { return Requirements{ }; },
    });
}

std::vector<Register::Base> Requirements::fixed_registers(const il::Binary::Operator op, const sem::Type& type) {
    if (op != il::Binary::Operator::Div && op != il::Binary::Operator::Mul) {
        return { };
    }

    if (op == il::Binary::Operator::Mul && has_imul_of_two_operands(type)) {
        return { };
    }

    // A gets the result, and D the remainder or the upper half of the product, which 8 bits keep in AH instead
    if (type.size() == Size::BYTE) {
        return { Register::Base::A };
    }

    return { Register::Base::A, Register::Base::D };
}

bool Requirements::has_imul_of_two_operands(const sem::Type& type) {
    return type.is_signed() && type.size() != Size::BYTE;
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
