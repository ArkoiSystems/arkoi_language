#pragma once

#include <ranges>
#include <utility>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/il/operand.hpp"
#include "arkoi_language/il/visitor.hpp"

namespace arkoi::il {
/**
 * @brief Represents an unconditional jump to a target label.
 */
class Goto final {
public:
    /**
     * @brief Constructs a `Goto` instruction.
     *
     * @param label The name of the target basic block label.
     * @param span The source location of this instruction.
     */
    explicit Goto(std::string label, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _label(std::move(label)) { }

    /**
     * @brief Accepts a visitor to process this `Goto` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the result variable defined by the call.
     *
     * @return A vector containing the `_result` variable.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> defs() const { return { }; }

    /**
     * @brief Returns the argument operands used by the call.
     *
     * @return A vector of `_arguments`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> uses() const { return { }; }

    /**
     * @brief Returns whether this instruction is constant.
     *
     * @return Always false for `Goto`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the target label of the jump.
     *
     * @return A reference to the label string, const-qualified when this object is const.
     */
    [[nodiscard]] auto& label(this auto& self) { return self._label; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    std::string _label;
};

/**
 * @brief Represents a conditional jump (if-then-else) in the IL.
 *
 * If the condition evaluates to true, control transfers to `branch`.
 * Otherwise, it transfers to `next`.
 */
class If final {
public:
    /**
     * @brief Constructs an `If` instruction.
     *
     * @param condition The operand to evaluate as a boolean.
     * @param next The label to jump to if the condition is false.
     * @param branch The label to jump to if the condition is true.
     * @param span The source location of this instruction.
     */
    If(Operand condition, std::string next, std::string branch, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _branch(std::move(branch)),
        _next(std::move(next)),
        _condition(std::move(condition)) { }

    /**
     * @brief Accepts a visitor to process this `If` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the result variable defined by this instruction.
     *
     * @return A vector containing the `_result` variable.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> defs() const { return { }; }

    /**
     * @brief Returns the operands used by this conditional jump.
     *
     * @return A vector containing the `_condition` operand.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return { _condition }; }

    /**
     * @brief Checks if the condition is an immediate constant.
     *
     * @return True if `_condition` is an `Immediate`.
     */
    [[nodiscard]] bool is_constant() const { return std::holds_alternative<Immediate>(_condition); }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the condition operand.
     *
     * @return A reference to the `Operand`, const-qualified when this object is const.
     */
    [[nodiscard]] auto& condition(this auto& self) { return self._condition; }

    /**
     * @brief Returns the label for the true branch.
     *
     * @return A reference to the `branch` label, const-qualified when this object is const.
     */
    [[nodiscard]] auto& branch(this auto& self) { return self._branch; }

    /**
     * @brief Returns the label for the false branch (fallthrough).
     *
     * @return A reference to the `next` label, const-qualified when this object is const.
     */
    [[nodiscard]] auto& next(this auto& self) { return self._next; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    std::string _branch;
    std::string _next;
    Operand _condition;
};

/**
 * @brief Represents a function call in the IL.
 *
 * A `Call` defines a result variable and uses a list of argument operands.
 */
class Call final {
public:
    /**
     * @brief Constructs a `Call` instruction.
     *
     * @param result The variable where the function's return value will be stored.
     * @param name The name of the function to be called.
     * @param arguments The list of operands passed as arguments.
     * @param span The source location of this instruction.
     */
    Call(Variable result,
         std::string name,
         std::vector<Operand>&& arguments,
         std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _arguments(std::move(arguments)),
        _name(std::move(name)),
        _result(std::move(result)) { }

    /**
     * @brief Accepts a visitor to process this `Call` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the result variable defined by the call.
     *
     * @return A vector containing the `_result` variable.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the argument operands used by the call.
     *
     * @return A vector of `_arguments`.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return _arguments; }

    /**
     * @brief Checks if the call is constant.
     *
     * @return Always false for `Call`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the list of argument operands.
     *
     * @return A reference to the argument vector, const-qualified when this object is const.
     */
    [[nodiscard]] auto& arguments(this auto& self) { return self._arguments; }

    /**
     * @brief Returns the result variable.
     *
     * @return A reference to the `_result` variable, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /**
     * @brief Returns the name of the function being called.
     *
     * @return A reference to the function name string, const-qualified when this object is const.
     */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    std::vector<Operand> _arguments;
    std::string _name;
    Variable _result;
};

/**
 * @brief Represents a return instruction.
 *
 * Transfers control back to the caller and optionally returns a value.
 */
class Return final {
public:
    /**
     * @brief Constructs a `Return` instruction.
     *
     * @param value The operand containing the value to return.
     * @param span The source location of this instruction.
     */
    explicit Return(Operand value, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _value(std::move(value)) { }

    /**
     * @brief Accepts a visitor to process this `Return` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the result variable defined by the call.
     *
     * @return A vector containing the `_result` variable.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> defs() const { return { }; }

    /**
     * @brief Returns the operand used for the return value.
     *
     * @return A vector containing the `_value` operand.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return { _value }; }

    /**
     * @brief Checks if the return is constant.
     *
     * @return Always false for `Return`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the operand being returned.
     *
     * @return A reference to the `_value` operand, const-qualified when this object is const.
     */
    [[nodiscard]] auto& value(this auto& self) { return self._value; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Operand _value;
};

/**
 * @brief Represents a binary operation between two operands.
 */
class Binary final {
public:
    /**
     * @brief Supported binary operators in the IL.
     */
    enum class Operator {
        Add,          ///< '+'
        Sub,          ///< '-'
        Mul,          ///< '*'
        Div,          ///< '/'
        GreaterThan,  ///< '>'
        LessThan,     ///< '<'
        GreaterEqual, ///< '>='
        LessEqual,    ///< '<='
        Equal,        ///< '=='
        NotEqual,     ///< '!='
    };

public:
    /**
     * @brief Constructs a `Binary` operation instruction.
     *
     * @param result The variable to store the result of the operation.
     * @param left The left operand.
     * @param op The binary operator to apply.
     * @param right The right operand.
     * @param op_type The semantic type of the operands.
     * @param span The source location of this instruction.
     */
    Binary(Variable result,
           Operand left,
           const Operator op,
           Operand right,
           sem::Type op_type,
           std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _op_type(op_type),
        _result(std::move(result)),
        _left(std::move(left)),
        _right(std::move(right)),
        _op(op) { }

    /**
     * @brief Accepts a visitor to process this `Binary` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the result variable defined by this operation.
     *
     * @return A vector containing the `_result` variable.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the operands used by this operation.
     *
     * @return A vector containing the `_left` and `_right` operands.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return { _left, _right }; }

    /**
     * @brief Checks if both operands are immediate constants.
     *
     * @return True if both `_left` and `_right` are `Immediate`.
     */
    [[nodiscard]] bool is_constant() const {
        return std::holds_alternative<Immediate>(_left) && std::holds_alternative<Immediate>(_right);
    }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the result variable.
     *
     * @return A reference to the `_result` variable, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /**
     * @brief Returns the right operand.
     *
     * @return A reference to the `_right` operand, const-qualified when this object is const.
     */
    [[nodiscard]] auto& right(this auto& self) { return self._right; }

    /**
     * @brief Returns the left operand.
     *
     * @return A reference to the `_left` operand, const-qualified when this object is const.
     */
    [[nodiscard]] auto& left(this auto& self) { return self._left; }

    /**
     * @brief Returns the type of the operands.
     *
     * @return A reference to the `sem::Type`, const-qualified when this object is const.
     */
    [[nodiscard]] auto& op_type(this auto& self) { return self._op_type; }

    /**
     * @brief Returns the operator.
     *
     * @return A reference to the `Operator`, const-qualified when this object is const.
     */
    [[nodiscard]] auto& op(this auto& self) { return self._op; }

    /**
     * @brief Converts an AST binary operator to its IL equivalent.
     *
     * @param op The `ast::Binary::Operator` from the AST.
     * @return The corresponding `il::Binary::Operator`.
     */
    [[nodiscard]] static Operator node_to_instruction(ast::Binary::Operator op);

private:
    std::optional<pretty_diagnostics::Span> _span;
    sem::Type _op_type;
    Variable _result;
    Operand _left;
    Operand _right;
    Operator _op;
};

/**
 * @brief Represents a type conversion (cast) instruction.
 */
class Cast final {
public:
    /**
     * @brief Constructs a `Cast` instruction.
     *
     * @param result The target variable for the casted value.
     * @param source The operand to be converted.
     * @param from The original semantic type of the operand.
     * @param span The source location of this instruction.
     */
    Cast(Variable result, Operand source, sem::Type from, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _source(std::move(source)),
        _from(from) { }

    /**
     * @brief Accepts a visitor to process this `Cast` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the result variable defined by the cast.
     *
     * @return A vector containing the `_result` variable.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the source operand used for the cast.
     *
     * @return A vector containing the `_source` operand.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return { _source }; }

    /**
     * @brief Checks if the source operand is an immediate constant.
     *
     * @return True if `_source` is an `Immediate`.
     */
    [[nodiscard]] bool is_constant() const { return std::holds_alternative<Immediate>(_source); }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the source operand.
     *
     * @return A reference to the `_source` operand, const-qualified when this object is const.
     */
    [[nodiscard]] auto& source(this auto& self) { return self._source; }

    /**
     * @brief Returns the target result variable.
     *
     * @return A reference to the `_result` variable, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /**
     * @brief Returns the original type of the source operand.
     *
     * @return A reference to the `_from` type, const-qualified when this object is const.
     */
    [[nodiscard]] auto& from(this auto& self) { return self._from; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Operand _source;
    sem::Type _from;
};

/**
 * @brief Represents a stack memory allocation (`alloca`).
 *
 * Allocates space on the stack for a local variable or structure.
 */
class Alloca final {
public:
    /**
     * @brief Constructs an `Alloca` instruction.
     *
     * @param result The memory location representing the stack allocation.
     * @param span The source location of this instruction.
     */
    Alloca(Memory result, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)) { }

    /**
     * @brief Accepts a visitor to process this `Alloca` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the memory location defined by the allocation.
     *
     * @return A vector containing the `_result` memory operand.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the argument operands used by the call.
     *
     * @return A vector of `_arguments`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> uses() const { return { }; }

    /**
     * @brief Checks if the allocation is constant.
     *
     * @return Always false for `Alloca`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the allocated memory location.
     *
     * @return A reference to the `_result` memory location, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Memory _result;
};

/**
 * @brief Represents a memory load instruction.
 *
 * Reads a value from a memory location into a variable.
 */
class Load final {
public:
    /**
     * @brief Constructs a `Load` instruction.
     *
     * @param result The variable to store the loaded value.
     * @param source The memory location to read from.
     * @param span The source location of this instruction.
     */
    Load(Variable result, Memory source, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _source(std::move(source)) { }

    /**
     * @brief Accepts a visitor to process this `Load` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the result variable defined by the load.
     *
     * @return A vector containing the `_result` variable.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the memory location used by the load.
     *
     * @return A vector containing the `_source` memory operand.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return { _source }; }

    /**
     * @brief Checks if the load is constant.
     *
     * @return Always false for `Load`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the target variable.
     *
     * @return A reference to the `_result` variable, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /**
     * @brief Returns the source memory location.
     *
     * @return A reference to the `_source` memory location, const-qualified when this object is const.
     */
    [[nodiscard]] auto& source(this auto& self) { return self._source; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Memory _source;
};

/**
 * @brief Represents a memory store instruction.
 *
 * Writes an operand's value into a target memory location.
 */
class Store final {
public:
    /**
     * @brief Constructs a `Store` instruction.
     *
     * @param result The target memory location to write to.
     * @param source The operand whose value will be stored.
     * @param span The source location of this instruction.
     */
    Store(Memory result, Operand source, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _source(std::move(source)),
        _result(std::move(result)) { }

    /**
     * @brief Accepts a visitor to process this `Store` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Returns the result variable defined by the call.
     *
     * @return A vector containing the `_result` variable.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the operands used for the store.
     *
     * Note: the target memory location is often considered a 'use' of the address.
     *
     * @return A vector containing the `_source` operand.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return { _source }; }

    /**
     * @brief Checks if the store is constant.
     *
     * @return Always false for `Store`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the target memory location.
     *
     * @return A reference to the `_result` memory location, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /**
     * @brief Returns the source operand.
     *
     * @return A reference to the `_source` operand, const-qualified when this object is const.
     */
    [[nodiscard]] auto& source(this auto& self) { return self._source; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Operand _source;
    Memory _result;
};

/**
 * @brief Instruction to assign a value to an argument of the following `Call`.
 *
 * Every argument of a call has its own `Argument` instruction before the call, so that its result can be assigned to
 * the register or stack slot that the calling convention requires.
 *
 * @see Call
 */
class Argument final {
public:
    /**
     * @brief Constructs an `Argument` instruction.
     *
     * @param result The variable that is passed to the function.
     * @param source The operand that contains the value of the argument.
     * @param span The optional source code span of the argument.
     */
    Argument(Variable result, Operand source, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _source(std::move(source)) { }

    /**
     * @brief Accepts a visitor to process this `Argument` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Checks if the instruction is constant.
     *
     * @return Always false for `Argument`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * The span includes the starting and ending positions in the source file.
     * There may be no span attached to this instruction, so this could also be
     * std::nullopt.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the result variable defined by this instruction.
     *
     * @return A vector containing the `_result` variable.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the source operand used by this instruction.
     *
     * @return A vector containing the `_source` operand.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return { _source }; }

    /**
     * @brief Returns the result operand.
     *
     * @return A reference to the `_result` variable, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /**
     * @brief Returns the source operand.
     *
     * @return A reference to the `_source` operand, const-qualified when this object is const.
     */
    [[nodiscard]] auto& source(this auto& self) { return self._source; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Operand _source;
};

/**
 * @brief Represents a Phi node in Static Single Assignment (SSA) form.
 *
 * A Phi instruction selects one of several values depending on the
 * predecessor block from which control flow reached the current block.
 *
 * @see BasicBlock
 */
class Phi final {
public:
    /**
     * @brief Maps each predecessor basic block label to its corresponding incoming operand.
     */
    using Incoming = std::unordered_map<std::string, Variable>;

public:
    /**
     * @brief Constructs a `Phi` instruction.
     *
     * @param result The variable where the selected value will be stored.
     * @param incoming A map from basic block labels to operands.
     * @param span An optional source span for diagnostic purposes.
     */
    Phi(Variable result, Incoming incoming, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _incoming(std::move(incoming)),
        _result(std::move(result)) { }

    /**
     * @brief Accepts a visitor to process this `Phi` instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Checks if the instruction is constant.
     *
     * @return Always false for `Phi`.
     */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /**
     * @brief Returns the optional source code span associated with this instruction.
     *
     * @return The optional `pretty_diagnostics::Span` of the node.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the result variable defined by this instruction.
     *
     * @return A vector containing the `_result` variable.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the set of operands used as incoming values.
     *
     * @return A vector containing all operands from the `_incoming` map.
     */
    [[nodiscard]] std::vector<Operand> uses() const {
        const auto values = _incoming | std::views::values;
        return { values.begin(), values.end() };
    }

    /**
     * @brief Returns the result variable.
     *
     * @return A reference to the `_result` variable, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /**
     * @brief Returns the map of incoming values.
     *
     * @return A reference to the `_incoming` map, const-qualified when this object is const.
     */
    [[nodiscard]] auto& incoming(this auto& self) { return self._incoming; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Incoming _incoming;
    Variable _result;
};

/**
 * @brief Represents an SSA assignment instruction.
 */
class Assign final {
public:
    /**
     * @brief Constructs an Assign instruction.
     *
     * @param result The SSA variable being defined.
     * @param value The operand assigned to the result.
     * @param span Optional source span for diagnostics.
     */
    Assign(Variable result, Operand value, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _value(std::move(value)) { }

    /**
     * @brief Accepts a visitor to process this instruction.
     *
     * @param visitor The visitor to accept.
     */
    void accept(Visitor& visitor) { visitor.visit(*this); }

    /**
     * @brief Checks whether the instruction is constant.
     *
     * @return True if the assigned value is constant.
     */
    [[nodiscard]] bool is_constant() const { return std::holds_alternative<Immediate>(_value); }

    /**
     * @brief Returns the optional source span.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /**
     * @brief Returns the SSA variable defined by this instruction.
     *
     * @return A vector containing the result variable.
     */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /**
     * @brief Returns the operand used by this instruction.
     *
     * @return A vector containing the assigned value.
     */
    [[nodiscard]] std::vector<Operand> uses() const { return { _value }; }

    /**
     * @brief Returns the result variable.
     *
     * @return A reference to the result variable, const-qualified when this object is const.
     */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /**
     * @brief Sets the given operand as current value.
     *
     * @param value The operand to set.
     */
    void set_value(Operand value) { _value = std::move(value); }

    /**
     * @brief Returns the assigned value.
     *
     * @return A reference to the assigned value, const-qualified when this object is const.
     */
    [[nodiscard]] auto& value(this auto& self) { return self._value; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Operand _value;
};

/**
 * @brief A container for any IL instruction, implemented as a `std::variant`.
 *
 * This allows for type-safe polymorphic handling of instructions without
 * the overhead of virtual calls for every operation, while still supporting
 * the `Visitor` pattern.
 */
struct Instruction final :
    std::variant<Goto, If, Cast, Call, Return, Binary, Alloca, Store, Load, Argument, Phi, Assign> {
    using variant::variant;

    /**
     * @brief Dispatches the visitor to the underlying instruction type.
     */
    void accept(Visitor& visitor);

    /**
     * @brief Forwards the `defs` call to the underlying instruction.
     */
    [[nodiscard]] std::vector<Operand> defs() const;

    /**
     * @brief Forwards the `uses` call to the underlying instruction.
     */
    [[nodiscard]] std::vector<Operand> uses() const;

    /**
     * @brief Forwards the `is_constant` call to the underlying instruction.
     */
    [[nodiscard]] bool is_constant() const;

    /**
     * @brief Returns whether this instruction ends a basic block.
     *
     * @return True for a `Goto`, `If` or `Return`.
     */
    [[nodiscard]] bool is_terminator() const;

    /**
     * @brief Forwards the `span` call to the underlying instruction.
     */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const;
};

/**
 * @brief Streams a detailed description of a `Binary::Operator`.
 *
 * @param os The output stream.
 * @param op The binary operator to describe.
 * @return A reference to the output stream @p os
 */
std::ostream& operator<<(std::ostream& os, const Binary::Operator& op);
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
