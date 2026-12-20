#pragma once

#include <array>
#include <cstdint>
#include <variant>

#include "arkoi_language/utils/size.hpp"

namespace arkoi::x86_64 {
/** @brief A register of the processor, or the lower part of it. */
class Register {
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
class Memory {
public:
    /** @brief The start of the address, which is a label, a fixed number or the value of a register. */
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

    /** @brief Sets the start of the address. */
    void set_address(const Address& address) { _address = address; }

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
struct Immediate : std::variant<std::string, uint64_t, int64_t, uint32_t, int32_t, double, float, bool> {
    using variant::variant;
};

/** @brief Anything that an instruction can read or write. */
struct Operand : std::variant<Memory, Register, Immediate> {
    using variant::variant;
};

/**
 * @brief Prints the name of a register for its size (e.g. `eax`).
 *
 * @param os The stream to print to.
 * @param reg The register to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Register& reg);

/**
 * @brief Prints the part of a register's name that is independent of its size (e.g. `a` for `eax`).
 *
 * @param os The stream to print to.
 * @param base The register to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Register::Base& base);

/**
 * @brief Prints a place in the memory with its size (e.g. `DWORD PTR [rbp - 4]`).
 *
 * @param os The stream to print to.
 * @param memory The place to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Memory& memory);

/**
 * @brief Prints the start of an address.
 *
 * @param os The stream to print to.
 * @param address The address to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Memory::Address& address);

/**
 * @brief Prints a constant or the name of a label.
 *
 * @param os The stream to print to.
 * @param immediate The value to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Immediate& immediate);

/**
 * @brief Prints an operand.
 *
 * @param os The stream to print to.
 * @param operand The operand to print.
 * @return The given stream.
 */
std::ostream& operator<<(std::ostream& os, const Operand& operand);

static constexpr std::array INTEGER_CALLEE_SAVED{
    Register::Base::B, Register::Base::R12, Register::Base::R13, Register::Base::R14, Register::Base::R15,
};

static constexpr std::array INTEGER_CALLER_SAVED{
    Register::Base::A,  Register::Base::C,  Register::Base::D,  Register::Base::SI,
    Register::Base::DI, Register::Base::R8, Register::Base::R9,
};

static constexpr std::array FLOATING_CALLER_SAVED{
    Register::Base::XMM8,  Register::Base::XMM9,  Register::Base::XMM12,
    Register::Base::XMM13, Register::Base::XMM14, Register::Base::XMM15,
};

static constexpr std::array INTEGER_ARGUMENT_REGISTERS{
    Register::Base::DI, Register::Base::SI, Register::Base::D,
    Register::Base::C,  Register::Base::R8, Register::Base::R9,
};

static constexpr std::array SSE_ARGUMENT_REGISTERS{
    Register::Base::XMM0, Register::Base::XMM1, Register::Base::XMM2, Register::Base::XMM3,
    Register::Base::XMM4, Register::Base::XMM5, Register::Base::XMM6, Register::Base::XMM7,
};

static constexpr Register RSP(Register::Base::SP, Size::QWORD);
static constexpr Register RBP(Register::Base::BP, Size::QWORD);
static constexpr Register RAX(Register::Base::A, Size::QWORD);
static constexpr Register RDX(Register::Base::D, Size::QWORD);
static constexpr Register RDI(Register::Base::DI, Size::QWORD);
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
