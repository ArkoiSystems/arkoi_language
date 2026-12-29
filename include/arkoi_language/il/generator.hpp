#pragma once

#include <string_view>
#include <vector>

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/sem/type.hpp"

namespace arkoi::il {
/** @brief A comparison `value op bound`, which takes part in stopping the program if it holds. */
struct StopCondition final {
    Operand value;
    Binary::Operator op{ };
    Operand bound;
    bool negated{ false };
};

/** @brief The conditions that all have to hold to stop the program. */
using StopConditions = std::vector<StopCondition>;

/**
 * @brief Translates the AST into the intermediate language.
 *
 * Every variable, parameter and return value gets a place on the stack, which is accessed by `Load` and `Store`. The
 * `SSAPromoter` replaces these places with variables afterwards.
 *
 * The types must already be resolved by the `sem::TypeResolver`.
 */
class Generator final : ast::Visitor {
public:
    /**
     * @brief Constructs a `Generator`.
     *
     * @param program The program to translate.
     */
    explicit Generator(ast::Program& program) :
        _program(program) { }

    /**
     * @brief Translates the whole program, which is only done once.
     *
     * @return The module with all functions.
     */
    [[nodiscard]] Module generate();

private:
    /** @brief Generates all functions. */
    void visit(ast::Program& node) override;

    /**
     * @brief Reserves memory for the return value and the parameters, then generates the block and the exit.
     *
     * If the block doesn't end with a return statement, its end is marked by an `Unreachable`.
     */
    void visit(ast::Function& node) override;

    /** @brief Does nothing, as the function is defined elsewhere and a call only needs its name and its convention. */
    void visit([[maybe_unused]] ast::ExternFunction& node) override { }

    /** @brief Generates the statements up to the first one that ends the block, as the others can't be reached. */
    void visit(ast::Block& node) override;

    /** @brief Does nothing, as the function already generates its parameters. */
    void visit(ast::Parameter&) override { }

    /** @brief Assigns the literal to a temporary variable. */
    void visit(ast::Immediate& node) override;

    /**
     * @brief Assigns a numeric literal to a temporary variable.
     *
     * @param node The literal to generate.
     * @throws utils::InternalError If the literal can't have its type.
     */
    void _visit_numeric(const ast::Immediate& node);

    /**
     * @brief Assigns a boolean literal to a temporary variable.
     *
     * @param node The literal to generate.
     */
    void _visit_boolean(const ast::Immediate& node);

    /**
     * @brief Assigns a text literal to a temporary variable, with its escape sequences already replaced.
     *
     * @param node The literal to generate.
     */
    void _visit_text(const ast::Immediate& node);

    /** @brief Reserves memory for the variable and stores its initial value. */
    void visit(ast::Variable& node) override;

    /** @brief Stores the returned value and jumps to the exit of the function. */
    void visit(ast::Return& node) override;

    /** @brief Loads the value of the variable. */
    void visit(ast::Identifier& node) override;

    /** @brief Generates both operands and the operation, or jumps if the operator is logical. */
    void visit(ast::Binary& node) override;

    /** @brief Generates a negation as a subtraction from zero, and nothing but the operand for a plus. */
    void visit(ast::Unary& node) override;

    /**
     * @brief Generates a logical and, where the right operand is only evaluated if the left one is true.
     *
     * @param node The operation to generate.
     */
    void _visit_and(ast::Binary& node);

    /**
     * @brief Generates a logical or, where the right operand is only evaluated if the left one is false.
     *
     * @param node The operation to generate.
     */
    void _visit_or(ast::Binary& node);

    /**
     * @brief Generates a comparison whose type doesn't hold every value of one operand, which keeps its own type.
     *
     * That is a signed integer next to a u64, or a 64-bit integer next to a floating-point number. The answer is
     * written into memory, which promoting to SSA turns into a phi.
     *
     * @param left The left operand.
     * @param right The right operand.
     * @param node The comparison.
     */
    void _visit_exact_comparison(Operand left, Operand right, const ast::Binary& node);

    /**
     * @brief Compares a signed integer with a u64 by checking its sign first.
     *
     * A negative value is smaller than every u64, and every other one is compared as u64.
     *
     * @param value The signed integer.
     * @param other The u64.
     * @param op The comparison of both.
     * @param result The memory that gets the answer.
     * @param merge The block that every path continues with.
     * @param span The place in the source.
     */
    void _compare_signed_with_u64(const Operand& value,
                                  const Operand& other,
                                  Binary::Operator op,
                                  const Memory& result,
                                  BasicBlock* merge,
                                  const pretty_diagnostics::Span& span);

    /**
     * @brief Compares a 64-bit integer with an f64, which can't hold every 64-bit integer.
     *
     * The integer is rounded to an f64 first, which keeps the order, so the answer is already right if both differ.
     * Otherwise the f64 is a whole number, and they're compared as integers.
     *
     * @param integer The 64-bit integer.
     * @param number The f64.
     * @param op The comparison of both.
     * @param result The memory that gets the answer.
     * @param merge The block that every path continues with.
     * @param span The place in the source.
     */
    void _compare_integer_with_float(const Operand& integer,
                                     const Operand& number,
                                     Binary::Operator op,
                                     const Memory& result,
                                     BasicBlock* merge,
                                     const pretty_diagnostics::Span& span);

    /** @brief Generates the value and its conversion. */
    void visit(ast::Cast& node) override;

    /** @brief Generates the new value and stores it in the memory of the variable. */
    void visit(ast::Assign& node) override;

    /** @brief Generates all arguments before the call, so the calls inside of them are already finished. */
    void visit(ast::Call& node) override;

    /** @brief Generates a block for each branch, and one behind the statement if it can be reached. */
    void visit(ast::If& node) override;

    /** @brief Generates a block for the condition, one for the body and one behind the loop. */
    void visit(ast::While& node) override;

    /**
     * @brief Generates an expression and returns its result.
     *
     * @param node The expression to generate.
     * @return The operand that contains the result.
     * @throws utils::InternalError If the node has no result, as it isn't an expression.
     */
    [[nodiscard]] Operand _generate_operand(ast::Node& node);

    /** @brief Returns whether the current block already ends with a `Goto`, so nothing may be added to it. */
    [[nodiscard]] bool _is_terminated() const;

    /**
     * @brief Ends the current block with a jump, unless it has already ended (e.g. with a return statement).
     *
     * @param target The block to jump to.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    void _connect(BasicBlock* target, const std::optional<pretty_diagnostics::Span>& span = std::nullopt);

    /**
     * @brief Creates the label for a new block.
     *
     * @return The label, which is unique in the module (e.g. `L1`).
     */
    [[nodiscard]] std::string _make_label_symbol();

    /**
     * @brief Creates a temporary variable.
     *
     * @param type The type of the variable.
     * @return The variable, whose name is unique in the function.
     */
    [[nodiscard]] Variable _make_temporary(const sem::Type& type);

    /**
     * @brief Creates a place on the stack, which still has to be reserved by an `Alloca`.
     *
     * @param type The type of the stored value.
     * @return The place, whose name is unique in the function.
     */
    [[nodiscard]] Memory _make_memory(const sem::Type& type);

    /**
     * @brief Stops the program if all conditions of one of the groups hold, and continues in a new block otherwise.
     *
     * Each comparison is only calculated if the ones before it in its group hold, and all groups share one block that
     * stops.
     *
     * @param type The type of the values and bounds that the conditions compare.
     * @param groups The groups of conditions, none of them empty.
     * @param message The message that the program writes before it stops.
     * @param span The place in the source, which the message names.
     */
    void _stop_if_any(const sem::Type& type,
                      const std::vector<StopConditions>& groups,
                      std::string message,
                      const pretty_diagnostics::Span& span);

    /**
     * @brief Stops the program if a condition that is already calculated holds, and continues in a new block otherwise.
     *
     * @param condition The condition, which has the type `@bool`.
     * @param message The message that the program writes before it stops.
     * @param span The place in the source, which the message names.
     */
    void _stop_if(const Operand& condition, std::string message, const pretty_diagnostics::Span& span);

    /**
     * @brief Stops the program if the calculation that was just generated doesn't fit into its type.
     *
     * @param result The variable that the calculation assigned, which has to be one that can overflow.
     * @param name The name of the result in the message (e.g. `sum`).
     * @param span The place of the calculation.
     */
    void _check_overflow(const Variable& result, std::string_view name, const pretty_diagnostics::Span& span);

    /**
     * @brief Stops the program before an integer division that the processor can't calculate.
     *
     * A divisor of zero stops, and so does the smallest signed value divided by -1, whose quotient is one larger than
     * the largest value. Floating-point divisions aren't checked, as they become infinity or NaN instead.
     *
     * @param dividend The value that is divided.
     * @param divisor The value it's divided by.
     * @param type The type of the division.
     * @param span The place of the division.
     */
    void _check_division(const Operand& dividend,
                         const Operand& divisor,
                         const sem::Type& type,
                         const pretty_diagnostics::Span& span);

    /**
     * @brief Stops the program if a written conversion gets a value that doesn't fit into its new type.
     *
     * Nothing is checked if the new type holds every value of the old one. A smaller floating-point type only stops
     * for a finite value, as infinity and NaN exist in both.
     *
     * @param value The value to convert.
     * @param from The type of the value.
     * @param to The type it's converted to.
     * @param span The place of the conversion.
     */
    void _check_range(const Operand& value,
                      const sem::Type& from,
                      const sem::Type& to,
                      const pretty_diagnostics::Span& span);

private:
    std::unordered_map<std::shared_ptr<sem::Symbol>, Memory> _allocas;
    std::optional<Memory> _return_temp;
    ast::Program& _program;
    Module _module;

    std::optional<Operand> _current_operand;
    Function* _current_function{ nullptr };
    BasicBlock* _current_block{ nullptr };

    size_t _label_index{ };
    size_t _temp_index{ };
};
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
