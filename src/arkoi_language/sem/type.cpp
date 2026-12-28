#include "arkoi_language/sem/type.hpp"

#include <bit>
#include <limits>
#include <utility>

using namespace arkoi::sem;
using namespace arkoi;

bool Integral::operator==(const Integral& other) const {
    return _size == other._size && _sign == other._sign;
}

bool Integral::operator!=(const Integral& other) const {
    return !(other == *this);
}

uint64_t Integral::max() const {
    switch (_size) {
        case Size::BYTE: return _sign ? std::numeric_limits<int8_t>::max() : std::numeric_limits<uint8_t>::max();
        case Size::WORD: return _sign ? std::numeric_limits<int16_t>::max() : std::numeric_limits<uint16_t>::max();
        case Size::DWORD: return _sign ? std::numeric_limits<int32_t>::max() : std::numeric_limits<uint32_t>::max();
        case Size::QWORD: return _sign ? std::numeric_limits<int64_t>::max() : std::numeric_limits<uint64_t>::max();
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

int64_t Integral::min() const {
    return _sign ? -static_cast<int64_t>(max()) - 1 : 0;
}

int Integral::digits() const {
    return std::bit_width(max());
}

std::optional<Integral> Integral::smallest_signed_holder() const {
    if (_sign) {
        return *this;
    }

    // The sign needs one more bit, which the next larger size has
    switch (_size) {
        case Size::BYTE: return S16_TYPE;
        case Size::WORD: return S32_TYPE;
        case Size::DWORD: return S64_TYPE;
        case Size::QWORD: return std::nullopt;
    }

    std::unreachable();
}

bool Floating::operator==(const Floating& other) const {
    return _size == other._size;
}

bool Floating::operator!=(const Floating& other) const {
    return !(other == *this);
}

int Floating::digits() const {
    return _size == Size::QWORD ? std::numeric_limits<double>::digits : std::numeric_limits<float>::digits;
}

int Floating::max_exponent() const {
    return _size == Size::QWORD ? std::numeric_limits<double>::max_exponent : std::numeric_limits<float>::max_exponent;
}

bool Boolean::operator==(const Boolean&) const {
    return true;
}

bool Boolean::operator!=(const Boolean&) const {
    return false;
}

Pointer::Pointer(const Type& pointee) :
    _pointee(std::make_shared<const Type>(pointee)) { }

bool Pointer::operator==(const Pointer& other) const {
    return *_pointee == *other._pointee;
}

bool Pointer::operator!=(const Pointer& other) const {
    return !(other == *this);
}

Size Type::size() const {
    return std::visit([](const auto& value) { return value.size(); }, *this);
}

bool Type::is_arithmetic() const {
    return std::holds_alternative<Integral>(*this) || std::holds_alternative<Floating>(*this);
}

bool Type::is_scalar() const {
    return is_arithmetic() || std::holds_alternative<Boolean>(*this);
}

bool Type::is_signed() const {
    return visit(match{
        [](const Integral& integral) { return integral.sign(); },
        [](const Floating&) { return true; },
        [](const auto&) { return false; },
    });
}

bool Type::holds_all_values_of(const Type& other) const {
    return std::visit(
        match{
            [](const Integral& source, const Integral& target) {
                return (!source.sign() || target.sign()) && source.digits() <= target.digits();
            },
            [](const Integral& source, const Floating& target) { return source.digits() <= target.digits(); },
            [](const Floating& source, const Floating& target) { return source.digits() <= target.digits(); },
            // Until conditions are strict, a boolean is also a number, where false and true are 0 and 1
            [](const Boolean&, const Integral&) { return true; },
            [](const Boolean&, const Floating&) { return true; },
            [&](const auto&, const auto&) { return other == *this; },
        },
        other,
        *this);
}

std::string sem::to_string(const Integral& type) {
    return std::format("{}{}", type.sign() ? "s" : "u", size_to_bits(type.size()));
}

std::string sem::to_string(const Floating& type) {
    return std::format("f{}", size_to_bits(type.size()));
}

std::string_view sem::to_string(const Boolean&) {
    return "bool";
}

std::string sem::to_string(const Pointer& type) {
    return std::format("*{}", type.pointee());
}

std::string sem::to_string(const Type& type) {
    return std::visit([](const auto& value) { return std::format("{}", value); }, type);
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
