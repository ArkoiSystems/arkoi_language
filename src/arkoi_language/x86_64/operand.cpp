#include "arkoi_language/x86_64/operand.hpp"

#include <cstdlib>
#include <utility>
#include <variant>

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::x86_64;
using namespace arkoi;

bool Register::operator==(const Register& other) const {
    return _size == other._size && _base == other._base;
}

bool Register::operator!=(const Register& other) const {
    return !(other == *this);
}

bool Memory::operator==(const Memory& other) const {
    return _index == other._index && _scale == other._scale && _displacement == other._displacement &&
        _address == other._address && _size == other._size;
}

bool Memory::operator!=(const Memory& other) const {
    return !(other == *this);
}

bool Operand::is_register(const Register::Base base) const {
    const auto* reg = std::get_if<Register>(this);
    return reg && reg->base() == base;
}

std::string x86_64::to_string(const Register& reg) {
    if (reg.base() >= Register::Base::R8 && reg.base() <= Register::Base::R15) {
        switch (reg.size()) {
            case Size::BYTE: return std::format("{}b", reg.base());
            case Size::WORD: return std::format("{}w", reg.base());
            case Size::DWORD: return std::format("{}d", reg.base());
            case Size::QWORD: return std::format("{}", reg.base());
        }
    }

    if (reg.base() >= Register::Base::SI && reg.base() <= Register::Base::BP) {
        switch (reg.size()) {
            case Size::BYTE: return std::format("{}l", reg.base());
            case Size::WORD: return std::format("{}", reg.base());
            case Size::DWORD: return std::format("e{}", reg.base());
            case Size::QWORD: return std::format("r{}", reg.base());
        }
    }

    if (reg.base() >= Register::Base::A && reg.base() <= Register::Base::B) {
        switch (reg.size()) {
            case Size::BYTE: return std::format("{}l", reg.base());
            case Size::WORD: return std::format("{}x", reg.base());
            case Size::DWORD: return std::format("e{}x", reg.base());
            case Size::QWORD: return std::format("r{}x", reg.base());
        }
    }

    if (reg.base() >= Register::Base::XMM0 && reg.base() <= Register::Base::XMM15) {
        return std::format("{}", reg.base());
    }

    throw utils::InternalError("This register is not implemented");
}

std::string_view x86_64::to_string(Register::Base base) {
    switch (base) {
        case Register::Base::A: return "a";
        case Register::Base::C: return "c";
        case Register::Base::D: return "d";
        case Register::Base::B: return "b";
        case Register::Base::SI: return "si";
        case Register::Base::DI: return "di";
        case Register::Base::SP: return "sp";
        case Register::Base::BP: return "bp";
        case Register::Base::R8: return "r8";
        case Register::Base::R9: return "r9";
        case Register::Base::R10: return "r10";
        case Register::Base::R11: return "r11";
        case Register::Base::R12: return "r12";
        case Register::Base::R13: return "r13";
        case Register::Base::R14: return "r14";
        case Register::Base::R15: return "r15";
        case Register::Base::XMM0: return "xmm0";
        case Register::Base::XMM1: return "xmm1";
        case Register::Base::XMM2: return "xmm2";
        case Register::Base::XMM3: return "xmm3";
        case Register::Base::XMM4: return "xmm4";
        case Register::Base::XMM5: return "xmm5";
        case Register::Base::XMM6: return "xmm6";
        case Register::Base::XMM7: return "xmm7";
        case Register::Base::XMM8: return "xmm8";
        case Register::Base::XMM9: return "xmm9";
        case Register::Base::XMM10: return "xmm10";
        case Register::Base::XMM11: return "xmm11";
        case Register::Base::XMM12: return "xmm12";
        case Register::Base::XMM13: return "xmm13";
        case Register::Base::XMM14: return "xmm14";
        case Register::Base::XMM15: return "xmm15";
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

std::string x86_64::to_string(const Memory& memory) {
    auto text = std::format("{} PTR [{}", memory.size(), memory.address());

    if (memory.index() != 1) {
        text += std::format(" + {}", memory.index());
    }

    if (memory.scale() != 1) {
        text += std::format(" * {}", memory.scale());
    }

    if (memory.displacement() < 0) {
        text += std::format(" - {}", std::abs(memory.displacement()));
    } else if (memory.displacement() > 0) {
        text += std::format(" + {}", std::abs(memory.displacement()));
    }

    return text + "]";
}

std::string x86_64::to_string(const Memory::Address& address) {
    return address.visit(match{
        [](const std::string& label) { return std::format("rip + {}", label); },
        [](const auto& value) { return std::format("{}", value); },
    });
}

std::string x86_64::to_string(const Immediate& immediate) {
    return immediate.visit(match{
        [](const bool& value) -> std::string { return value ? "1" : "0"; },
        [](const auto& value) { return std::format("{}", value); },
    });
}

std::string x86_64::to_string(const Operand& operand) {
    return std::visit([](const auto& value) { return std::format("{}", value); }, operand);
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
