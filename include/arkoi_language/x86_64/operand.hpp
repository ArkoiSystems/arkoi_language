#pragma once

#include <cstdint>
#include <format>
#include <string>
#include <string_view>
#include <variant>

#include "arkoi_language/utils/size.hpp"
#include "arkoi_language/utils/utils.hpp"

namespace arkoi::x86_64 {
/** @brief A register of the processor, or the lower part of it. */
class Register final {
public:
    /** @brief The registers without their size (e.g. `A` for `AL`, `AX`, `EAX` and `RAX`). */
    enum class Base {
        A,
        C,
        D,
        B,
        SI,
        DI,
        SP,
        BP,
        R8,
        R9,
        R10,
        R11,
        R12,
        R13,
        R14,
        R15,
        XMM0,
        XMM1,
        XMM2,
        XMM3,
        XMM4,
        XMM5,
        XMM6,
        XMM7,
        XMM8,
        XMM9,
        XMM10,
        XMM11,
        XMM12,
        XMM13,
        XMM14,
        XMM15,
    };

public:
    /**
     * @brief Constructs a `Register`.
     *
     * @param base The register.
     * @param size The size of the part that is used.
     */
    constexpr Register(const Base base, const Size size) :
        _size(size),
        _base(base) { }

    /**
     * @brief Checks if two registers have the same base and size.
     *
     * @param other The register to compare with.
     * @return True if the registers are equal.
     */
    bool operator==(const Register& other) const;

    /**
     * @brief Checks if two registers differ in their base or size.
     *
     * @param other The register to compare with.
     * @return True if the registers differ.
     */
    bool operator!=(const Register& other) const;

    /** @brief Sets the size of the part that is used. */
    void set_size(const Size size) { _size = size; }

    /** @brief Returns the size of the part that is used. */
    [[nodiscard]] auto size(this auto& self) { return self._size; }

    /** @brief Returns the register without its size. */
    [[nodiscard]] auto base(this auto& self) { return self._base; }

private:
    Size _size;
    Base _base;
};

/** @brief A place in the memory (e.g. `[rbp - 8]`). */
class Memory final {
public:
    /** @brief The start of the address, which is a label relative to `rip`, a fixed number or the value of a register.
     */
    struct Address : std::variant<std::string, int64_t, Register> {
        using variant::variant;
    };

public:
    /**
     * @brief Constructs a `Memory` with all parts of the address.
     *
     * @param size The size of the value.
     * @param address The register that contains the start of the address.
     * @param index The index, which is left out if it's 1.
     * @param scale The factor of the index, which is left out if it's 1.
     * @param displacement The offset in bytes, which can be negative.
     */
    Memory(const Size size, Register address, const int64_t index, const int64_t scale, const int64_t displacement) :
        _displacement(displacement),
        _address(address),
        _index(index),
        _scale(scale),
        _size(size) { }

    /**
     * @brief Constructs a `Memory` with an offset to a register.
     *
     * @param size The size of the value.
     * @param address The register that contains the start of the address.
     * @param displacement The offset in bytes, which can be negative.
     */
    Memory(const Size size, Register address, const int64_t displacement) :
        _displacement(displacement),
        _address(address),
        _index(1),
        _scale(1),
        _size(size) { }

    /**
     * @brief Constructs a `Memory` without an offset.
     *
     * @param size The size of the value.
     * @param address The address of the value.
     */
    Memory(const Size size, Address address) :
        _displacement(0),
        _address(std::move(address)),
        _index(1),
        _scale(1),
        _size(size) { }

    /**
     * @brief Checks if two places have the same address and size.
     *
     * @param other The place to compare with.
     * @return True if the places are equal.
     */
    bool operator==(const Memory& other) const;

    /**
     * @brief Checks if two places differ in their address or size.
     *
     * @param other The place to compare with.
     * @return True if the places differ.
     */
    bool operator!=(const Memory& other) const;

    /** @brief Returns the offset in bytes. */
    [[nodiscard]] auto displacement(this auto& self) { return self._displacement; }

    /** @brief Returns the start of the address. */
    [[nodiscard]] auto& address(this auto& self) { return self._address; }

    /** @brief Returns the factor of the index. */
    [[nodiscard]] auto scale(this auto& self) { return self._scale; }

    /** @brief Returns the index. */
    [[nodiscard]] auto index(this auto& self) { return self._index; }

    /** @brief Returns the size of the value. */
    [[nodiscard]] auto size(this auto& self) { return self._size; }

private:
    int64_t _displacement;
    Address _address;
    int64_t _index;
    int64_t _scale;
    Size _size;
};

/** @brief A constant value or the name of a label. */
struct Immediate final : std::variant<std::string, uint64_t, int64_t, uint32_t, int32_t, double, float, bool> {
    using variant::variant;
};

/** @brief Anything that an instruction can read or write. */
struct Operand final : std::variant<Memory, Register, Immediate> {
    using variant::variant;

    /**
     * @brief Checks if the operand is a register with the given base, at any size.
     *
     * @param base The base of the register, such as `A` for `al`, `ax`, `eax` and `rax`.
     * @return True if the operand is such a register.
     */
    [[nodiscard]] bool is_register(Register::Base base) const;
};

static constexpr Register RSP(Register::Base::SP, Size::QWORD);
static constexpr Register RBP(Register::Base::BP, Size::QWORD);
static constexpr Register RAX(Register::Base::A, Size::QWORD);
static constexpr Register RDX(Register::Base::D, Size::QWORD);
static constexpr Register RDI(Register::Base::DI, Size::QWORD);
static constexpr Register RSI(Register::Base::SI, Size::QWORD);

/**
 * @brief Returns the name of a register for its size, in the Intel syntax.
 *
 * @param reg The register to describe.
 * @return The name of the register (e.g. `eax`).
 */
std::string to_string(const Register& reg);

/**
 * @brief Returns the part of a register's name that doesn't depend on its size.
 *
 * @param base The base to describe.
 * @return The part of the name (e.g. `a` for `eax`).
 */
std::string_view to_string(Register::Base base);

/**
 * @brief Returns a place in the memory with its size, in the Intel syntax.
 *
 * @param memory The place to describe.
 * @return The size and the address of the place (e.g. `DWORD PTR [rbp - 4]`).
 */
std::string to_string(const Memory& memory);

/**
 * @brief Returns the start of an address, which is a label, a constant or a register.
 *
 * A label is relative to `rip`, so the code still works wherever it's loaded (e.g. in a position-independent program).
 *
 * @param address The address to describe.
 * @return The text of the label, constant or register (e.g. `rip + .Lfloat0` or `rbp`).
 */
std::string to_string(const Memory::Address& address);

/**
 * @brief Returns a constant or the name of a label in the Intel syntax, where a `bool` becomes 0 or 1.
 *
 * @param immediate The constant to describe.
 * @return The value of the constant or the name of the label (e.g. `42`).
 */
std::string to_string(const Immediate& immediate);

/**
 * @brief Returns an operand in the Intel syntax, which is a place in the memory, a register or a constant.
 *
 * @param operand The operand to describe.
 * @return The text of the place, register or constant (e.g. `eax`).
 */
std::string to_string(const Operand& operand);
} // namespace arkoi::x86_64

namespace std {
template <>
struct formatter<arkoi::x86_64::Register> : TextFormatter<arkoi::x86_64::Register> { };

template <>
struct formatter<arkoi::x86_64::Register::Base> : TextFormatter<arkoi::x86_64::Register::Base> { };

template <>
struct formatter<arkoi::x86_64::Memory> : TextFormatter<arkoi::x86_64::Memory> { };

template <>
struct formatter<arkoi::x86_64::Memory::Address> : TextFormatter<arkoi::x86_64::Memory::Address> { };

template <>
struct formatter<arkoi::x86_64::Immediate> : TextFormatter<arkoi::x86_64::Immediate> { };

template <>
struct formatter<arkoi::x86_64::Operand> : TextFormatter<arkoi::x86_64::Operand> { };
} // namespace std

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
