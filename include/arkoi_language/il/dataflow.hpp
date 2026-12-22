#pragma once

#include <cassert>
#include <concepts>
#include <stack>
#include <vector>

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/instruction.hpp"

namespace arkoi::il {
/** @brief The direction in which information is passed through a function. */
enum class DataflowDirection {
    Forward,  ///< From the entry to the exit (e.g. which definitions reach a place).
    Backward, ///< From the exit to the entry (e.g. which values are still needed).
};

/** @brief What a single state of an analysis belongs to. */
enum class DataflowGranularity {
    Block,       ///< Each `BasicBlock` has its own state.
    Instruction, ///< Each `Instruction` has its own state.
};

/**
 * @brief Describes an analysis that collects information along the control flow of a function.
 *
 * The `DataflowAnalysis` passes the states through the function until they don't change anymore. A pass decides how
 * they are combined and how a block or an instruction changes them.
 *
 * @tparam ResultType The type of the collected information.
 * @tparam DirectionType The direction in which the information is passed.
 * @tparam GranularityType Whether there is a state for each block or for each instruction.
 */
template <typename ResultType, DataflowDirection DirectionType, DataflowGranularity GranularityType>
class DataflowPass {
public:
    /** @brief What a state belongs to, which is either a block or an instruction. */
    using Target = std::conditional_t<GranularityType == DataflowGranularity::Block, BasicBlock, Instruction>;
    using Result [[maybe_unused]] = ResultType;

    /** @brief The information that is collected for a single place in the function. */
    using State = std::unordered_set<Result>;

    static constexpr auto GRANULARITY = GranularityType;
    static constexpr auto DIRECTION = DirectionType;

public:
    virtual ~DataflowPass() = default;

    /**
     * @brief Combines the states of all places that the information comes from.
     *
     * @param predecessors The states to combine, which belong to the following places in a backward analysis.
     * @return The combined state.
     */
    [[nodiscard]] virtual State merge(const std::vector<State>& predecessors) = 0;

    /**
     * @brief Returns the state that a target has before the analysis starts.
     *
     * @param function The function that contains the target.
     * @param target The block or the instruction.
     * @return The first state.
     */
    [[nodiscard]] virtual State initialize(Function& function, Target& target) = 0;

    /**
     * @brief Calculates how a target changes the state.
     *
     * @param target The block or the instruction.
     * @param state The state in front of the target, or the one behind it in a backward analysis.
     * @return The state on the other side of the target.
     */
    [[nodiscard]] virtual State transfer(Target& target, const State& state) = 0;
};

/** @brief Anything that derives from a `DataflowPass`. */
template <typename T>
concept DataflowPassConcept = requires {
    typename T::Result;
    { T::DIRECTION } -> std::convertible_to<DataflowDirection>;
    { T::GRANULARITY } -> std::convertible_to<DataflowGranularity>;
} && std::is_base_of_v<DataflowPass<typename T::Result, T::DIRECTION, T::GRANULARITY>, T>;

/**
 * @brief Runs a `DataflowPass` until the states don't change anymore.
 *
 * @tparam Pass The analysis to run.
 */
template <DataflowPassConcept Pass>
class DataflowAnalysis final {
public:
    /** @brief What a state belongs to, which is either a block or an instruction. */
    using Key = std::conditional_t<Pass::GRANULARITY == DataflowGranularity::Block, BasicBlock*, Instruction*>;
    using State = std::unordered_set<typename Pass::Result>;

public:
    /**
     * @brief Constructs a `DataflowAnalysis` with a new pass.
     *
     * @tparam Args The types of the arguments.
     * @param args The arguments for the constructor of the pass.
     */
    template <typename... Args>
    explicit DataflowAnalysis(Args&&... args) :
        _pass(std::make_shared<Pass>(std::forward<Args>(args)...)) { }

    /**
     * @brief Constructs a `DataflowAnalysis` with an existing pass, which allows to access it afterwards.
     *
     * @param pass The pass to run.
     */
    explicit DataflowAnalysis(std::shared_ptr<Pass> pass) :
        _pass(std::move(pass)) { }

    /**
     * @brief Analyzes a function, where the results of the previous one are discarded.
     *
     * @param function The function to analyze, where every block must have at least one instruction.
     */
    void run(Function& function);

    /** @brief Returns the states behind each block or instruction, independent of the direction. */
    [[nodiscard]] auto& out(this auto& self) { return self._out; }

    /** @brief Returns the states in front of each block or instruction, independent of the direction. */
    [[nodiscard]] auto& in(this auto& self) { return self._in; }

private:
    std::unordered_map<Key, State> _out;
    std::unordered_map<Key, State> _in;
    std::shared_ptr<Pass> _pass;
};

#include "arkoi_language/il/dataflow.tpp"
} // namespace arkoi::il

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
