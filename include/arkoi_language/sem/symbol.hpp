#pragma once

#include <memory>
#include <optional>
#include <string>
#include <utility>
#include <vector>

#include "arkoi_language/front/token.hpp"
#include "arkoi_language/sem/calling_convention.hpp"
#include "arkoi_language/sem/type.hpp"

namespace arkoi::sem {
/** @brief The name of the function that starts the program. */
static constexpr std::string MAIN_FUNCTION = "main";

/** @brief The symbol of the start of the program, which calls `main` and comes from libc or from the compiler. */
static constexpr std::string START_SYMBOL = "_start";

/** @brief The prefix of the functions of Arkoi in the assembly, which keeps them apart from the ones of C. */
static constexpr std::string ARKOI_SYMBOL_PREFIX = "arkoi_";

/** @brief The symbol of a variable or a parameter. */
class Variable final {
public:
    static constexpr auto KIND = "variable";

public:
    /**
     * @brief Constructs a `Variable` whose type is set later by the `TypeResolver`.
     *
     * @param name The name of the variable.
     * @param is_mutable Whether the variable is declared with `mut`, so it can be changed after its declaration.
     */
    Variable(front::Token name, const bool is_mutable) :
        _name(std::move(name)),
        _is_mutable(is_mutable) { }

    /**
     * @brief Returns the type of the variable.
     *
     * @throws std::bad_optional_access If the type isn't set yet.
     */
    [[nodiscard]] auto& type(this auto& self) { return self._type.value(); }

    /** @brief Sets the type of the variable. */
    void set_type(Type type) { _type = std::move(type); }

    /** @brief Returns the name of the variable. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

    /** @brief Returns whether the variable is declared with `mut`, so it can be changed after its declaration. */
    [[nodiscard]] bool is_mutable() const { return _is_mutable; }

private:
    std::optional<Type> _type;
    front::Token _name;
    bool _is_mutable;
};

/** @brief The symbol of a function. */
class Function final {
public:
    static constexpr auto KIND = "function";

public:
    /**
     * @brief Constructs a `Function` whose parameters and return type are set later.
     *
     * @param name The name of the function.
     * @param convention The calling convention of the function.
     */
    Function(front::Token name, CallingConvention convention) :
        _convention(convention),
        _name(std::move(name)) { }

    /** @brief Returns the symbols of the parameters. */
    [[nodiscard]] auto& parameters(this auto& self) { return self._parameters; }

    /** @brief Sets the symbols of the parameters. */
    void set_parameters(std::vector<std::shared_ptr<Variable>>&& symbols) { _parameters = std::move(symbols); }

    /** @brief Returns the name of the function. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

    /**
     * @brief Returns the return type of the function.
     *
     * @throws std::bad_optional_access If the return type isn't set yet.
     */
    [[nodiscard]] auto& return_type(this auto& self) { return self._return_type.value(); }

    /** @brief Sets the return type of the function. */
    void set_return_type(Type type) { _return_type = std::move(type); }

    /** @brief Returns the calling convention of the function. */
    [[nodiscard]] auto& convention(this auto& self) { return self._convention; }

private:
    std::vector<std::shared_ptr<Variable>> _parameters;
    std::optional<Type> _return_type;
    CallingConvention _convention;
    front::Token _name;
};

/** @brief Something that a name can refer to, which is either a function or a variable. */
struct Symbol final : std::variant<Function, Variable> {
    using variant::variant;

    /** @brief Returns the name of the symbol. */
    [[nodiscard]] const front::Token& name() const;
};
} // namespace arkoi::sem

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
