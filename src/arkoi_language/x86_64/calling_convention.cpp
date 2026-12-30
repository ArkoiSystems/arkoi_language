#include "arkoi_language/x86_64/calling_convention.hpp"

#include <algorithm>
#include <array>
#include <utility>

using namespace arkoi::x86_64;
using namespace arkoi;

static constexpr size_t STACK_SLOT_SIZE = 8;

static constexpr std::array C_INTEGER_ARGUMENTS{
    Register::Base::DI, Register::Base::SI, Register::Base::D,
    Register::Base::C,  Register::Base::R8, Register::Base::R9,
};

static constexpr std::array C_FLOATING_ARGUMENTS{
    Register::Base::XMM0, Register::Base::XMM1, Register::Base::XMM2, Register::Base::XMM3,
    Register::Base::XMM4, Register::Base::XMM5, Register::Base::XMM6, Register::Base::XMM7,
};

static constexpr std::array C_INTEGER_CALLEE_SAVED{
    Register::Base::B, Register::Base::R12, Register::Base::R13, Register::Base::R14, Register::Base::R15,
};

static constexpr std::array C_INTEGER_CALLER_SAVED{
    Register::Base::A,  Register::Base::C,  Register::Base::D,  Register::Base::SI,
    Register::Base::DI, Register::Base::R8, Register::Base::R9,
};

static constexpr std::array<Register::Base, 0> C_FLOATING_CALLEE_SAVED{ };

static constexpr std::array C_FLOATING_CALLER_SAVED{
    Register::Base::XMM8,  Register::Base::XMM9,  Register::Base::XMM12,
    Register::Base::XMM13, Register::Base::XMM14, Register::Base::XMM15,
};

static constexpr size_t C_STACK_ALIGNMENT = 16;
static constexpr size_t C_REDZONE_SIZE = 128;

// The calling convention of C on Linux, which is defined by the System V ABI.
static constexpr CallingConvention C_CONVENTION{
    .integer_arguments = C_INTEGER_ARGUMENTS,
    .floating_arguments = C_FLOATING_ARGUMENTS,
    .integer_callee_saved = C_INTEGER_CALLEE_SAVED,
    .integer_caller_saved = C_INTEGER_CALLER_SAVED,
    .floating_callee_saved = C_FLOATING_CALLEE_SAVED,
    .floating_caller_saved = C_FLOATING_CALLER_SAVED,
    .integer_result = Register::Base::A,
    .floating_result = Register::Base::XMM0,
    .stack_alignment = C_STACK_ALIGNMENT,
    .redzone_size = C_REDZONE_SIZE,
};

// Uses the rules of C until it gets its own.
static constexpr CallingConvention ARKOI_CONVENTION = C_CONVENTION;

Register CallingConvention::result_register(const sem::Type& type) const {
    const auto is_floating = std::holds_alternative<sem::Floating>(type);
    return { is_floating ? floating_result : integer_result, type.size() };
}

bool CallingConvention::preserves(const Register::Base base) const {
    return std::ranges::contains(integer_callee_saved, base) || std::ranges::contains(floating_callee_saved, base);
}

const CallingConvention& CallingConvention::of(sem::CallingConvention convention) {
    switch (convention) {
        case sem::CallingConvention::Arkoi: return ARKOI_CONVENTION;
        case sem::CallingConvention::C: return C_CONVENTION;
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

ArgumentPlace ArgumentPlaces::next(const sem::Type& type) {
    const auto is_floating = std::holds_alternative<sem::Floating>(type);
    const auto& registers = is_floating ? _convention.floating_arguments : _convention.integer_arguments;

    auto& index = is_floating ? _floating : _integer;
    if (index < registers.size()) {
        return registers[index++];
    }

    const StackOffset offset{ _stack_size };
    _stack_size += STACK_SLOT_SIZE;

    return offset;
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
