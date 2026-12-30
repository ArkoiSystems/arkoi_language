#pragma once

#include <format>
#include <ranges>
#include <string_view>
#include <utility>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/il/operand.hpp"
#include "arkoi_language/sem/calling_convention.hpp"
#include "arkoi_language/utils/utils.hpp"

namespace arkoi::il {
/** @brief Jumps to another block. */
class Goto final {
public:
    /**
     * @brief Constructs a `Goto`.
     *
     * @param label The label of the block to jump to.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    explicit Goto(std::string label, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _label(std::move(label)) { }


    /** @brief Returns nothing, as the instruction doesn't assign a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> defs() const { return { }; }

    /** @brief Returns nothing, as the instruction doesn't read a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> uses() const { return { }; }

    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the label of the block to jump to. */
    [[nodiscard]] auto& label(this auto& self) { return self._label; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    std::string _label;
};

/**
 * @brief Marks the end of a function that doesn't return a value there.
 *
 * In a valid program it can never be executed, which is checked by the `opt::ReturnChecker`.
 */
class Unreachable final {
public:
    /**
     * @brief Constructs an `Unreachable`.
     *
     * @param span The place of the return type, as this is why a value is needed.
     */
    explicit Unreachable(pretty_diagnostics::Span span) :
        _span(std::move(span)) { }


    /** @brief Returns nothing, as the instruction doesn't assign a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> defs() const { return { }; }

    /** @brief Returns nothing, as the instruction doesn't read a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> uses() const { return { }; }

    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place of the return type, which is always known. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

private:
    pretty_diagnostics::Span _span;
};

/** @brief Stops the program with a message, as it can't continue (e.g. a value doesn't fit into its new type). */
class Stop final {
public:
    /**
     * @brief Constructs a `Stop`.
     *
     * @param message The message that the program writes before it stops.
     * @param span The place in the source, which the message names.
     */
    Stop(std::string message, pretty_diagnostics::Span span) :
        _span(std::move(span)),
        _message(std::move(message)) { }

    /** @brief Returns nothing, as the instruction doesn't assign a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> defs() const { return { }; }

    /** @brief Returns nothing, as the instruction doesn't read a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> uses() const { return { }; }

    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the message that the program writes before it stops. */
    [[nodiscard]] const std::string& message() const { return _message; }

    /** @brief Returns the place in the source, which is always known. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

private:
    pretty_diagnostics::Span _span;
    std::string _message;
};

/** @brief Jumps to one of two blocks, depending on a condition. */
class If final {
public:
    /**
     * @brief Constructs an `If`.
     *
     * @param condition The condition to check.
     * @param next The label of the block to jump to if the condition is false.
     * @param branch The label of the block to jump to if the condition is true.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    If(Operand condition, std::string next, std::string branch, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _branch(std::move(branch)),
        _next(std::move(next)),
        _condition(std::move(condition)) { }


    /** @brief Returns nothing, as the instruction doesn't assign a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> defs() const { return { }; }

    /** @brief Returns the condition. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _condition }; }

    /** @brief Returns whether the condition is a constant. */
    [[nodiscard]] bool is_constant() const { return std::holds_alternative<Immediate>(_condition); }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the condition. */
    [[nodiscard]] auto& condition(this auto& self) { return self._condition; }

    /** @brief Returns the label of the block to jump to if the condition is true. */
    [[nodiscard]] auto& branch(this auto& self) { return self._branch; }

    /** @brief Returns the label of the block to jump to if the condition is false. */
    [[nodiscard]] auto& next(this auto& self) { return self._next; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    std::string _branch;
    std::string _next;
    Operand _condition;
};

/**
 * @brief Calls a function and stores its result.
 *
 * The values of the arguments are assigned by an `Argument` for each of them, which come before the call.
 */
class Call final {
public:
    /**
     * @brief Constructs a `Call`.
     *
     * @param result The variable that gets the returned value.
     * @param name The name of the called function.
     * @param arguments The results of the `Argument` instructions, in the order of the parameters.
     * @param convention The calling convention of the called function.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Call(Variable result,
         std::string name,
         std::vector<Operand>&& arguments,
         sem::CallingConvention convention,
         std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _convention(convention),
        _arguments(std::move(arguments)),
        _name(std::move(name)),
        _result(std::move(result)) { }


    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns the arguments. */
    [[nodiscard]] std::vector<Operand> uses() const { return _arguments; }

    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the arguments in the order of the parameters. */
    [[nodiscard]] auto& arguments(this auto& self) { return self._arguments; }

    /** @brief Returns the variable that gets the returned value. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the name of the called function. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

    /** @brief Returns the calling convention of the called function. */
    [[nodiscard]] auto& convention(this auto& self) { return self._convention; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    sem::CallingConvention _convention;
    std::vector<Operand> _arguments;
    std::string _name;
    Variable _result;
};

/** @brief Leaves the function with a value, which is always the last instruction of the exit block. */
class Return final {
public:
    /**
     * @brief Constructs a `Return`.
     *
     * @param value The value to return.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    explicit Return(Operand value, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _value(std::move(value)) { }


    /** @brief Returns nothing, as the instruction doesn't assign a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> defs() const { return { }; }

    /** @brief Returns the value to return. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _value }; }

    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the value to return. */
    [[nodiscard]] auto& value(this auto& self) { return self._value; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Operand _value;
};

/** @brief Calculates a value from two operands. */
class Binary final {
public:
    /** @brief The operators that have two operands, where the logical ones are generated as jumps instead. */
    enum class Operator {
        Add,          ///< `+`
        Sub,          ///< `-`
        Mul,          ///< `*`
        Div,          ///< `/`
        GreaterThan,  ///< `>`
        LessThan,     ///< `<`
        GreaterEqual, ///< `>=`
        LessEqual,    ///< `<=`
        Equal,        ///< `==`
        NotEqual,     ///< `!=`
    };

public:
    /**
     * @brief Constructs a `Binary`.
     *
     * @param result The variable that gets the result.
     * @param left The left operand.
     * @param op The operator.
     * @param right The right operand.
     * @param op_type The type of both operands.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Binary(Variable result,
           Operand left,
           const Operator op,
           Operand right,
           sem::Type op_type,
           std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _op_type(std::move(op_type)),
        _result(std::move(result)),
        _left(std::move(left)),
        _right(std::move(right)),
        _op(op) { }


    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns both operands. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _left, _right }; }

    /** @brief Returns whether both operands are constants. */
    [[nodiscard]] bool is_constant() const {
        return std::holds_alternative<Immediate>(_left) && std::holds_alternative<Immediate>(_right);
    }

    /** @brief Returns whether the operator compares the operands, which gives a boolean instead of a calculation. */
    [[nodiscard]] bool is_comparison() const;

    /**
     * @brief Returns whether a `Status` can tell that the result doesn't fit into its type.
     *
     * Only a calculation of integers can overflow, as a floating-point number becomes infinity instead.
     */
    [[nodiscard]] bool can_overflow() const;

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the variable that gets the result. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the right operand. */
    [[nodiscard]] auto& right(this auto& self) { return self._right; }

    /** @brief Returns the left operand. */
    [[nodiscard]] auto& left(this auto& self) { return self._left; }

    /**
     * @brief Returns the type of both operands, which differs from the one of the result if the operator is a
     * comparison.
     */
    [[nodiscard]] auto& op_type(this auto& self) { return self._op_type; }

    /** @brief Returns the operator. */
    [[nodiscard]] auto& op(this auto& self) { return self._op; }

    /**
     * @brief Converts an operator of the AST.
     *
     * @param op The operator, which must not be logical.
     * @return The same operator for an instruction.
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
 * @brief Gives a status of the calculation that assigned a variable, such as whether its result fits into its type.
 *
 * The status directly follows the calculation, as the processor only keeps it until the next one.
 */
class Status final {
public:
    /** @brief The statuses that a calculation can have. */
    enum class Kind {
        Overflow, ///< The result doesn't fit into its type, so it wrapped around.
    };

    /**
     * @brief Constructs a `Status`.
     *
     * @param result The variable that gets whether the calculation has the status.
     * @param kind The status to check.
     * @param operand The variable that the calculation directly before assigned.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Status(Variable result, const Kind kind, Variable operand, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _operand(std::move(operand)),
        _kind(kind) { }

    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns the variable of the calculation, which stays alive as long as its status is needed. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _operand }; }

    /** @brief Returns false, as only the calculation before knows the status. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the variable that gets whether the calculation has the status. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the status to check. */
    [[nodiscard]] Kind kind() const { return _kind; }

    /** @brief Returns the variable that the calculation directly before assigned. */
    [[nodiscard]] const Variable& operand() const { return _operand; }

    /**
     * @brief Returns whether this is a status of the calculation, which assigns its operand and can provide its kind.
     *
     * @param calculation The calculation directly before.
     * @return True if the calculation has this status.
     */
    [[nodiscard]] bool belongs_to(const Binary& calculation) const;

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Variable _operand;
    Kind _kind;
};

/** @brief Converts a value to another type. */
class Cast final {
public:
    /**
     * @brief Constructs a `Cast`.
     *
     * @param result The variable that gets the converted value, where its type is the one to convert to.
     * @param source The value to convert.
     * @param from The type of the value.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Cast(Variable result, Operand source, sem::Type from, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _source(std::move(source)),
        _from(std::move(from)) { }


    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns the value to convert. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _source }; }

    /** @brief Returns whether the value to convert is a constant. */
    [[nodiscard]] bool is_constant() const { return std::holds_alternative<Immediate>(_source); }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the value to convert. */
    [[nodiscard]] auto& source(this auto& self) { return self._source; }

    /** @brief Returns the variable that gets the converted value. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the type of the value before the conversion. */
    [[nodiscard]] auto& from(this auto& self) { return self._from; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Operand _source;
    sem::Type _from;
};

/** @brief Reserves memory on the stack for a single value. */
class Alloca final {
public:
    /**
     * @brief Constructs an `Alloca`.
     *
     * @param result The reserved memory, where its type determines the size.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Alloca(Memory result, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)) { }


    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns nothing, as the instruction doesn't read a value. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] std::vector<Operand> uses() const { return { }; }

    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the reserved memory. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Memory _result;
};

/** @brief Reads a value from the memory. */
class Load final {
public:
    /**
     * @brief Constructs a `Load`.
     *
     * @param result The variable that gets the value.
     * @param source The memory to read from.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Load(Variable result, Memory source, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _source(std::move(source)) { }


    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns the memory to read from. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _source }; }

    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the variable that gets the value. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the memory to read from. */
    [[nodiscard]] auto& source(this auto& self) { return self._source; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Memory _source;
};

/** @brief Writes a value to the memory. */
class Store final {
public:
    /**
     * @brief Constructs a `Store`.
     *
     * @param result The memory to write to.
     * @param source The value to write.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Store(Memory result, Operand source, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _source(std::move(source)),
        _result(std::move(result)) { }


    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns the value to write, but not the memory, as that is only overwritten. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _source }; }

    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the memory to write to. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the value to write. */
    [[nodiscard]] auto& source(this auto& self) { return self._source; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Operand _source;
    Memory _result;
};

/**
 * @brief Assigns a value to an argument of the following `Call`.
 *
 * Every argument has its own instruction, so its result can be assigned to the register or the place on the stack that
 * the calling convention requires.
 */
class Argument final {
public:
    /**
     * @brief Constructs an `Argument`.
     *
     * @param result The variable that is passed to the function.
     * @param source The value of the argument.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Argument(Variable result, Operand source, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _source(std::move(source)) { }


    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns the value of the argument. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _source }; }

    /** @brief Returns the variable that is passed to the function. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the value of the argument. */
    [[nodiscard]] auto& source(this auto& self) { return self._source; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Operand _source;
};

/** @brief Selects one of several values, depending on the block that was executed before this one. */
class Phi final {
public:
    /** @brief The label of every predecessor with the value that is selected if the predecessor was executed. */
    using Incoming = std::unordered_map<std::string, Variable>;

public:
    /**
     * @brief Constructs a `Phi`.
     *
     * @param result The variable that gets the selected value.
     * @param incoming The value for each predecessor.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Phi(Variable result, Incoming incoming, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _incoming(std::move(incoming)),
        _result(std::move(result)) { }


    /** @brief Returns false, as the instruction can't be evaluated by the compiler. */
    // ReSharper disable once CppMemberFunctionMayBeStatic
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns the values of all predecessors. */
    [[nodiscard]] std::vector<Operand> uses() const {
        const auto values = _incoming | std::views::values;
        return { values.begin(), values.end() };
    }

    /** @brief Returns the variable that gets the selected value. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the value for each predecessor. */
    [[nodiscard]] auto& incoming(this auto& self) { return self._incoming; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Incoming _incoming;
    Variable _result;
};

/** @brief Assigns a value to a variable. */
class Assign final {
public:
    /**
     * @brief Constructs an `Assign`.
     *
     * @param result The variable that gets the value.
     * @param value The value to assign.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Assign(Variable result, Operand value, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _value(std::move(value)) { }


    /** @brief Returns whether the value is a constant. */
    [[nodiscard]] bool is_constant() const { return std::holds_alternative<Immediate>(_value); }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns the value to assign. */
    [[nodiscard]] std::vector<Operand> uses() const { return { _value }; }

    /** @brief Returns the variable that gets the value. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Sets the value to assign. */
    void set_value(Operand value) { _value = std::move(value); }

    /** @brief Returns the value to assign. */
    [[nodiscard]] auto& value(this auto& self) { return self._value; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    Operand _value;
};

/** @brief Assigns the address of a text to a variable, where the bytes are followed by a zero byte as C expects. */
class Text final {
public:
    /**
     * @brief Constructs a `Text`.
     *
     * @param result The variable that gets the address.
     * @param bytes The bytes of the text, without the zero byte at the end.
     * @param span The place in the source, or std::nullopt if there is none.
     */
    Text(Variable result, std::string bytes, std::optional<pretty_diagnostics::Span> span) :
        _span(std::move(span)),
        _result(std::move(result)),
        _bytes(std::move(bytes)) { }

    /** @brief Returns false, as the address is only known once the program is linked. */
    [[nodiscard]] bool is_constant() const { return false; }

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const { return _span; }

    /** @brief Returns the operand that gets a new value. */
    [[nodiscard]] std::vector<Operand> defs() const { return { _result }; }

    /** @brief Returns no operands, as the bytes are part of the instruction. */
    [[nodiscard]] std::vector<Operand> uses() const { return { }; }

    /** @brief Returns the variable that gets the address. */
    [[nodiscard]] auto& result(this auto& self) { return self._result; }

    /** @brief Returns the bytes of the text, without the zero byte at the end. */
    [[nodiscard]] auto& bytes(this auto& self) { return self._bytes; }

private:
    std::optional<pretty_diagnostics::Span> _span;
    Variable _result;
    std::string _bytes;
};

/** @brief Any instruction of the intermediate language. */
struct Instruction final :
    std::variant<Goto,
                 If,
                 Cast,
                 Call,
                 Return,
                 Binary,
                 Alloca,
                 Store,
                 Load,
                 Argument,
                 Phi,
                 Assign,
                 Text,
                 Unreachable,
                 Stop,
                 Status> {
    using variant::variant;


    /** @brief Returns the operands that get a new value. */
    [[nodiscard]] std::vector<Operand> defs() const;

    /** @brief Returns the operands that are read. */
    [[nodiscard]] std::vector<Operand> uses() const;

    /** @brief Returns whether the instruction only depends on constants, so the compiler can evaluate it. */
    [[nodiscard]] bool is_constant() const;

    /** @brief Returns whether the instruction ends a block, like `Goto`, `If`, `Return` and `Unreachable`. */
    [[nodiscard]] bool is_terminator() const;

    /** @brief Returns the place in the source that the instruction belongs to, or std::nullopt if there is none. */
    [[nodiscard]] std::optional<pretty_diagnostics::Span> span() const;
};

/**
 * @brief Returns the short name of an operator, as the IL writes it.
 *
 * @param op The operator to describe.
 * @return The short name of the operator (e.g. `add`).
 */
std::string_view to_string(Binary::Operator op);

/**
 * @brief Returns the comparison that gives the same answer if the operands are swapped.
 *
 * @param op The comparison to mirror, which mustn't be a calculation.
 * @return The mirrored comparison (e.g. `gth` for `lth`, and `equ` for `equ`).
 */
Binary::Operator mirror(Binary::Operator op);

/**
 * @brief Returns whether a comparison holds if its left operand is less than the right one.
 *
 * @param op The comparison, which mustn't be a calculation.
 * @return True for `lth`, `leq` and `neq`.
 */
bool holds_if_less(Binary::Operator op);

/**
 * @brief Returns the name of the result of a calculation, such as "sum" for `+`, which messages use.
 *
 * @param op The operator of the calculation, which mustn't be a comparison.
 * @return The name of its result.
 */
std::string_view result_name(Binary::Operator op);

/**
 * @brief Returns the name of a status, as the IL writes it.
 *
 * @param kind The status to describe.
 * @return The name of the status (e.g. `overflow`).
 */
std::string_view to_string(Status::Kind kind);

/**
 * @brief Returns an instruction as the IL writes it.
 *
 * @param instruction The instruction to describe.
 * @return The text of the instruction (e.g. `$03.0 @s32 = add @s32 $01.0, $02.0`).
 */
std::string to_string(const Instruction& instruction);
} // namespace arkoi::il

namespace std {
template <>
struct formatter<arkoi::il::Binary::Operator> : TextFormatter<arkoi::il::Binary::Operator> { };

template <>
struct formatter<arkoi::il::Status::Kind> : TextFormatter<arkoi::il::Status::Kind> { };

template <>
struct formatter<arkoi::il::Instruction> : TextFormatter<arkoi::il::Instruction> { };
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
