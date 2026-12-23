#pragma once

#include <format>
#include <string_view>
#include <utility>
#include <variant>

#include "arkoi_language/sem/type.hpp"
#include "arkoi_language/utils/utils.hpp"

namespace arkoi::il {
/** @brief A place on the stack, which is created by an `Alloca`. */
class Memory final {
public:
    /**
     * @brief Constructs a `Memory`.
     *
     * @param name The name, which is unique in the function.
     * @param type The type of the stored value.
     */
    Memory(std::string name, sem::Type type) :
        _name(std::move(name)),
        _type(std::move(type)) { }

    /**
     * @brief Compares the names of two places, so they can be sorted.
     *
     * @param rhs The place to compare with.
     * @return True if the name of this place comes first.
     */
    bool operator<(const Memory& rhs) const;

    /**
     * @brief Checks if two places have the same name.
     *
     * @param rhs The place to compare with.
     * @return True if the places are the same.
     */
    bool operator==(const Memory& rhs) const;

    /**
     * @brief Checks if two places have different names.
     *
     * @param rhs The place to compare with.
     * @return True if the places differ.
     */
    bool operator!=(const Memory& rhs) const;

    /** @brief Returns the type of the stored value. */
    [[nodiscard]] sem::Type type(this auto& self) { return self._type; }

    /** @brief Returns the name, which is unique in the function. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

private:
    std::string _name;
    sem::Type _type;
};

/**
 * @brief A value with a name, which is kept in a register if possible.
 *
 * In the static single assignment form, every assignment creates a new version of the variable.
 */
class Variable final {
public:
    /**
     * @brief Constructs a `Variable`.
     *
     * @param name The name of the variable.
     * @param type The type of the value.
     * @param version The version of the variable.
     */
    Variable(std::string name, sem::Type type, const size_t version = 0) :
        _name(std::move(name)),
        _version(version),
        _type(std::move(type)) { }

    /**
     * @brief Compares the names and then the versions of two variables, so they can be sorted.
     *
     * @param rhs The variable to compare with.
     * @return True if this variable comes first.
     */
    bool operator<(const Variable& rhs) const;

    /**
     * @brief Checks if two variables have the same name and version.
     *
     * @param rhs The variable to compare with.
     * @return True if the variables are the same.
     */
    bool operator==(const Variable& rhs) const;

    /**
     * @brief Checks if two variables differ in their name or version.
     *
     * @param rhs The variable to compare with.
     * @return True if the variables differ.
     */
    bool operator!=(const Variable& rhs) const;

    /** @brief Returns the type of the value. */
    [[nodiscard]] sem::Type type(this auto& self) { return self._type; }

    /** @brief Sets the version of the variable. */
    void set_version(const size_t version) { _version = version; }

    /** @brief Returns the version of the variable. */
    [[nodiscard]] auto version(this auto& self) { return self._version; }

    /** @brief Returns the name of the variable. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

private:
    std::string _name;
    size_t _version;
    sem::Type _type;
};

/**
 * @brief A constant value.
 *
 * There is nothing smaller than 32 bits except for `bool`, thus a constant of a smaller type is stored with 32 bits.
 */
struct Immediate final : std::variant<uint64_t, int64_t, uint32_t, int32_t, double, float, bool> {
    using variant::variant;

    /** @brief Returns the type of the stored value, which is at least 32 bits wide except for `bool`. */
    [[nodiscard]] sem::Type type() const;
};

/** @brief Anything that an instruction can read or write. */
struct Operand final : std::variant<Immediate, Variable, Memory> {
    using variant::variant;

    /** @brief Returns the type of the value. */
    [[nodiscard]] sem::Type type() const;
};

/**
 * @brief Returns a constant as the IL writes it, where a `bool` becomes 0 or 1.
 *
 * @param immediate The constant to describe.
 * @return The value of the constant (e.g. `42`).
 */
std::string to_string(const Immediate& immediate);

/**
 * @brief Returns a variable as the IL writes it, with its name and version.
 *
 * @param variable The variable to describe.
 * @return The name and the version of the variable (e.g. `$02.0`).
 */
std::string to_string(const Variable& variable);

/**
 * @brief Returns a place on the stack as the IL writes it.
 *
 * @param memory The place to describe.
 * @return The name of the place (e.g. `%01`).
 */
std::string to_string(const Memory& memory);

/**
 * @brief Returns an operand as the IL writes it, which is a constant, a variable or a place on the stack.
 *
 * @param operand The operand to describe.
 * @return The text of the constant, variable or place (e.g. `$02.0`).
 */
std::string to_string(const Operand& operand);
} // namespace arkoi::il

namespace std {
template <>
struct hash<arkoi::il::Variable> {
    /**
     * @brief Hashes the name and the version of a variable.
     *
     * @param variable The variable to hash.
     * @return The hash.
     */
    size_t operator()(const arkoi::il::Variable& variable) const noexcept;
};

template <>
struct hash<arkoi::il::Memory> {
    /**
     * @brief Hashes the name of a place on the stack.
     *
     * @param memory The place to hash.
     * @return The hash.
     */
    size_t operator()(const arkoi::il::Memory& memory) const noexcept;
};

template <>
struct hash<arkoi::il::Immediate> {
    /**
     * @brief Hashes the value of a constant, but not its type.
     *
     * @param immediate The constant to hash.
     * @return The hash.
     */
    size_t operator()(const arkoi::il::Immediate& immediate) const noexcept;
};

template <>
struct hash<arkoi::il::Operand> {
    /**
     * @brief Hashes an operand.
     *
     * @param operand The operand to hash.
     * @return The hash.
     */
    size_t operator()(const arkoi::il::Operand& operand) const noexcept;
};

template <>
struct formatter<arkoi::il::Immediate> : TextFormatter<arkoi::il::Immediate> { };

template <>
struct formatter<arkoi::il::Variable> : TextFormatter<arkoi::il::Variable> { };

template <>
struct formatter<arkoi::il::Memory> : TextFormatter<arkoi::il::Memory> { };

template <>
struct formatter<arkoi::il::Operand> : TextFormatter<arkoi::il::Operand> { };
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
