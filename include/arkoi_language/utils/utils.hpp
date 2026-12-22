#pragma once

#include <format>
#include <optional>
#include <string_view>
#include <type_traits>
#include <utility>

/**
 * @brief Combines several lambdas into one, where the type of the argument decides which of them is called.
 *
 * It's used to visit a `std::variant`:
 * @code
 * std::variant<int, float> value = 10;
 * value.visit(match{
 *     [](int number) { std::println("int: {}", number); },
 *     [](float number) { std::println("float: {}", number); },
 * });
 * @endcode
 *
 * @tparam Ts The types of the lambdas.
 */
template <class... Ts>
struct match : Ts... {
    using Ts::operator()...;
};

/**
 * @brief Replaces a value temporarily and restores the old one at the end of the scope.
 *
 * @tparam T The type of the value, which must be movable and swappable without throwing.
 */
template <typename T>
class [[nodiscard]] ScopedValue final {
    static_assert(std::is_nothrow_move_constructible_v<T>, "ScopedValue requires noexcept move construction");
    static_assert(std::is_nothrow_swappable_v<T>, "ScopedValue requires noexcept swap");

public:
    /**
     * @brief Replaces a value until this object is destroyed.
     *
     * @param target The value to replace.
     * @param init The temporary value.
     */
    explicit ScopedValue(T& target, T init) noexcept :
        _target(target),
        _saved(std::move(init)) {
        std::swap(_target, _saved);
    }

    /**
     * @brief Clears an optional until this object is destroyed.
     *
     * @param target The optional to clear.
     */
    explicit ScopedValue(T& target) noexcept :
        ScopedValue(target, std::nullopt) { }

    /** @brief Restores the old value. */
    ~ScopedValue() { std::swap(_target, _saved); }

    ScopedValue(const ScopedValue&) = delete;
    ScopedValue& operator=(const ScopedValue&) = delete;

    ScopedValue(ScopedValue&&) = delete;
    ScopedValue& operator=(ScopedValue&&) = delete;

    /**
     * @brief Changes the temporary value.
     *
     * @tparam U The type of the new value.
     * @param value The new value.
     */
    template <typename U>
        requires std::assignable_from<T&, U&&>
    void set(U&& value) noexcept(std::is_nothrow_assignable_v<T&, U&&>) {
        _target = std::forward<U>(value);
    }

    /** @brief Returns the temporary value. */
    [[nodiscard]] const T& target() const noexcept { return _target; }

    /** @brief Returns the temporary value. */
    [[nodiscard]] T& target() noexcept { return _target; }

    /** @brief Returns the old value, which gets restored. */
    [[nodiscard]] const T& saved() const noexcept { return _saved; }

    /** @brief Returns the old value, which gets restored. */
    [[nodiscard]] T& saved() noexcept { return _saved; }

private:
    T& _target;
    T _saved;
};

/**
 * @brief Takes the type from the value that gets replaced, not from the temporary one.
 *
 * @tparam T The type of the value that gets replaced.
 * @tparam U The type of the temporary value.
 */
template <typename T, typename U>
ScopedValue(T&, U&&) -> ScopedValue<T>;

/**
 * @brief The base of the `std::formatter` of every type that is turned into text by a `to_string()`.
 *
 * The `to_string()` is declared in the namespace of the type, where the call finds it. Each type then only needs one
 * line, which also keeps format options such as `{:>6}` working:
 * @code
 * template <>
 * struct std::formatter<arkoi::Size> : TextFormatter<arkoi::Size> { };
 * @endcode
 *
 * @tparam Type The type to format.
 */
template <typename Type>
struct TextFormatter : std::formatter<std::string_view> {
    /**
     * @brief Formats the text that the `to_string()` of the value returns.
     *
     * @param value The value to format.
     * @param context The context that receives the text.
     * @return The position behind the written text.
     */
    auto format(const Type& value, auto& context) const {
        return std::formatter<std::string_view>::format(to_string(value), context);
    }
};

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
