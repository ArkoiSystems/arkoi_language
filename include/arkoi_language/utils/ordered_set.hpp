#pragma once

#include <initializer_list>
#include <unordered_map>
#include <vector>

/**
 * @brief A set that can be iterated in the order in which the values were inserted.
 *
 * This makes the output of the compiler deterministic. The order only changes when a value is erased, as the last value
 * takes its place.
 *
 * @tparam T The type of the values, which must be hashable and comparable.
 */
template <typename T>
class OrderedSet {
public:
    using const_iterator = std::vector<T>::const_iterator;
    using iterator = std::vector<T>::iterator;

public:
    OrderedSet() = default;

    /**
     * @brief Constructs an `OrderedSet` with the given values.
     *
     * @param values The values in their order, where duplicates are skipped.
     */
    OrderedSet(std::initializer_list<T> values);

    /**
     * @brief Adds a value to the end, unless it already exists.
     *
     * @param value The value to insert.
     * @return True if the value was inserted.
     */
    bool insert(const T& value);

    /**
     * @brief Removes a value and moves the last one to its place, so no other values have to be moved.
     *
     * @param value The value to erase.
     * @return True if the value existed.
     */
    bool erase(const T& value);

    /**
     * @brief Checks if a value exists.
     *
     * @param value The value to look for.
     * @return True if the value exists.
     */
    [[nodiscard]] bool contains(const T& value) const;

    /** @brief Removes all values. */
    void clear();

    /** @brief Returns the number of values. */
    [[nodiscard]] size_t size() const { return _vector.size(); }

    /** @brief Returns whether there are no values. */
    [[nodiscard]] bool empty() const { return _vector.empty(); }

    /** @brief Returns a read-only iterator to the first value. */
    const_iterator begin() const { return _vector.begin(); }

    /** @brief Returns the read-only iterator behind the last value. */
    const_iterator end() const { return _vector.end(); }

    /** @brief Returns an iterator to the first value, which must not be changed through it. */
    iterator begin() { return _vector.begin(); }

    /** @brief Returns the iterator behind the last value. */
    iterator end() { return _vector.end(); }

private:
    std::unordered_map<T, size_t> _indices;
    std::vector<T> _vector;
};

#include "../../../src/arkoi_language/utils/ordered_set.tpp"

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
