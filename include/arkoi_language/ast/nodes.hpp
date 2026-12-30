#pragma once

#include <format>
#include <optional>
#include <string_view>
#include <type_traits>
#include <utility>
#include <variant>

#include "arkoi_language/ast/visitor.hpp"
#include "arkoi_language/front/token.hpp"
#include "arkoi_language/sem/calling_convention.hpp"
#include "arkoi_language/sem/symbol_table.hpp"
#include "arkoi_language/sem/type.hpp"
#include "arkoi_language/utils/utils.hpp"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

namespace arkoi::ast {
/**
 * @brief The base class of everything that the Abstract Syntax Tree (AST) consists of, like functions, statements and
 * expressions.
 */
class Node {
public:
    virtual ~Node() = default;

    /** @brief Calls the `visit()` of the visitor that belongs to the actual type of this node. */
    virtual void accept(Visitor& visitor) = 0;

    /**
     * @brief Calls the lambda that belongs to the actual type of this node (e.g. `node.visit(match{ ... })`).
     *
     * @param callback The lambdas, usually combined with `match`, which need one for each type of node and must all
     * return the same type.
     * @return What the called lambda returns, or nothing if the lambdas return `void`.
     */
    template <typename Callback>
    auto visit(const Callback& callback) {
        using Result = std::invoke_result_t<const Callback&, Program&>;

        if constexpr (std::is_void_v<Result>) {
            CallbackVisitor visitor(callback);
            accept(visitor);
        } else {
            std::optional<Result> result;
            const auto store = [&](auto& node) { result = callback(node); };

            CallbackVisitor visitor(store);
            accept(visitor);

            return std::move(result).value();
        }
    }

    /** @brief Returns the span of the node in the source. */
    [[nodiscard]] virtual pretty_diagnostics::Span span() const = 0;
};

/** @brief The root of the AST, which contains all functions of a source. */
class Program final : public Node {
public:
    /**
     * @brief Constructs a `Program`.
     *
     * @param statements The functions of the program.
     * @param span The span from the first to the last function.
     * @param table The symbols of the root scope.
     */
    Program(std::vector<std::unique_ptr<Node>>&& statements,
            pretty_diagnostics::Span span,
            std::shared_ptr<sem::SymbolTable> table) :
        _statements(std::move(statements)),
        _table(std::move(table)),
        _span(std::move(span)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the program in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the functions of the program. */
    [[nodiscard]] auto& statements(this auto& self) { return self._statements; }

    /** @brief Returns the symbols of the root scope. */
    [[nodiscard]] auto& table(this auto& self) { return self._table; }

private:
    std::vector<std::unique_ptr<Node>> _statements;
    std::shared_ptr<sem::SymbolTable> _table;
    pretty_diagnostics::Span _span;
};

/** @brief A list of statements with the same indentation, which has its own scope. */
class Block final : public Node {
public:
    /**
     * @brief Constructs a `Block`.
     *
     * @param statements The statements of the block.
     * @param span The span from the first to the last statement.
     * @param table The symbols of the scope.
     */
    Block(std::vector<std::unique_ptr<Node>>&& statements,
          pretty_diagnostics::Span span,
          std::shared_ptr<sem::SymbolTable> table) :
        _statements(std::move(statements)),
        _table(std::move(table)),
        _span(std::move(span)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the block in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the statements of the block. */
    [[nodiscard]] auto& statements(this auto& self) { return self._statements; }

    /** @brief Returns the symbols of the scope. */
    [[nodiscard]] auto& table(this auto& self) { return self._table; }

private:
    std::vector<std::unique_ptr<Node>> _statements;
    std::shared_ptr<sem::SymbolTable> _table;
    pretty_diagnostics::Span _span;
};

/** @brief The name of a function or a variable, both where it's defined and where it's used. */
class Identifier final : public Node {
public:
#define IDENTIFIER_KIND_TYPES \
    X(Function)               \
    X(Variable)

    /** @brief What the name belongs to. */
    enum class Kind {
#define X(element) element,
        IDENTIFIER_KIND_TYPES
#undef X // NOLINT(readability-trailing-comma)
    };

public:
    /**
     * @brief Constructs an `Identifier`, whose symbol is set later by the `sem::NameResolver`.
     *
     * @param value The token of the name.
     * @param kind What the name belongs to.
     * @param span The span of the name in the source.
     */
    Identifier(front::Token value, const Kind kind, pretty_diagnostics::Span span) :
        _span(std::move(span)),
        _value(std::move(value)),
        _kind(kind) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the name in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /**
     * @brief Returns the symbol that the name refers to.
     *
     * @throws std::bad_optional_access If the symbol isn't set yet.
     */
    [[nodiscard]] auto& symbol(this auto& self) { return self._symbol.value(); }

    /** @brief Sets the symbol that the name refers to. */
    void set_symbol(std::shared_ptr<sem::Symbol> symbol) { _symbol = std::move(symbol); }

    /** @brief Returns the token of the name. */
    [[nodiscard]] auto& value(this auto& self) { return self._value; }

    /** @brief Returns what the name belongs to. */
    [[nodiscard]] auto& kind(this auto& self) { return self._kind; }

private:
    std::optional<std::shared_ptr<sem::Symbol>> _symbol;
    pretty_diagnostics::Span _span;
    front::Token _value;
    Kind _kind;
};

/** @brief A parameter in the definition of a function. */
class Parameter final : public Node {
public:
    /**
     * @brief Constructs a `Parameter`.
     *
     * @param name The name of the parameter.
     * @param type The type of the parameter, with the span that includes the `@`.
     * @param span The span of the name and the type.
     */
    Parameter(Identifier name, pretty_diagnostics::Spanned<sem::Type> type, pretty_diagnostics::Span span) :
        _type(std::move(type)),
        _span(std::move(span)),
        _name(std::move(name)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the parameter in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the type of the parameter, with the span that includes the `@`. */
    [[nodiscard]] auto& type(this auto& self) { return self._type; }

    /** @brief Returns the name of the parameter. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

private:
    pretty_diagnostics::Spanned<sem::Type> _type;
    pretty_diagnostics::Span _span;
    Identifier _name;
};

/**
 * @brief The name, the parameters and the return type of a function, which a definition and a declaration with `extern`
 * share.
 */
class Signature final {
public:
    /**
     * @brief Constructs a `Signature`.
     *
     * @param name The name of the function.
     * @param parameters The parameters of the function.
     * @param type The return type of the function, with the span that includes the `@`.
     * @param table The symbols of the scope that contains the parameters.
     */
    Signature(Identifier name,
              std::vector<Parameter>&& parameters,
              pretty_diagnostics::Spanned<sem::Type> type,
              std::shared_ptr<sem::SymbolTable> table) :
        _type(std::move(type)),
        _table(std::move(table)),
        _parameters(std::move(parameters)),
        _name(std::move(name)) { }

    /** @brief Returns the parameters of the function. */
    [[nodiscard]] auto& parameters(this auto& self) { return self._parameters; }

    /** @brief Returns the symbols of the scope that contains the parameters. */
    [[nodiscard]] auto& table(this auto& self) { return self._table; }

    /** @brief Returns the return type of the function, with the span that includes the `@`. */
    [[nodiscard]] auto& type(this auto& self) { return self._type; }

    /** @brief Returns the name of the function. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

    /** @brief Returns whether this is the function that starts the program. */
    [[nodiscard]] bool is_main() const { return _name.value().span().substr() == sem::MAIN_FUNCTION; }

private:
    pretty_diagnostics::Spanned<sem::Type> _type;
    std::shared_ptr<sem::SymbolTable> _table;
    std::vector<Parameter> _parameters;
    Identifier _name;
};

/** @brief The definition of a function, with the block that a call executes. */
class Function final : public Node {
public:
    /**
     * @brief Constructs a `Function`.
     *
     * @param convention The calling convention between the brackets, or std::nullopt if there is none.
     * @param signature The name, the parameters and the return type, whose scope is around the one of the block.
     * @param block The block that is executed by a call.
     * @param span The span from the `fun` to the end of the block.
     */
    Function(std::optional<pretty_diagnostics::Spanned<sem::CallingConvention>> convention,
             Signature&& signature,
             std::unique_ptr<Block>&& block,
             pretty_diagnostics::Span span) :
        _convention(std::move(convention)),
        _span(std::move(span)),
        _block(std::move(block)),
        _signature(std::move(signature)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the function in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the calling convention between the brackets, or std::nullopt if there is none. */
    [[nodiscard]] auto& convention(this auto& self) { return self._convention; }

    /** @brief Returns the name, the parameters and the return type of the function. */
    [[nodiscard]] auto& signature(this auto& self) { return self._signature; }

    /** @brief Returns the block that is executed by a call. */
    [[nodiscard]] auto& block(this auto& self) { return self._block; }

private:
    std::optional<pretty_diagnostics::Spanned<sem::CallingConvention>> _convention;
    pretty_diagnostics::Span _span;
    std::unique_ptr<Block> _block;
    Signature _signature;
};

/** @brief The declaration of a function that is defined elsewhere, such as one of libc, which starts with `extern`. */
class ExternFunction final : public Node {
public:
    /**
     * @brief Constructs an `ExternFunction`.
     *
     * @param convention The calling convention between the brackets, which a declaration with `extern` always names.
     * @param signature The name, the parameters and the return type.
     * @param span The span from the `extern` to the end of the return type.
     */
    ExternFunction(pretty_diagnostics::Spanned<sem::CallingConvention> convention,
                   Signature&& signature,
                   pretty_diagnostics::Span span) :
        _convention(std::move(convention)),
        _span(std::move(span)),
        _signature(std::move(signature)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the declaration in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the calling convention between the brackets. */
    [[nodiscard]] auto& convention(this auto& self) { return self._convention; }

    /** @brief Returns the name, the parameters and the return type of the function. */
    [[nodiscard]] auto& signature(this auto& self) { return self._signature; }

private:
    pretty_diagnostics::Spanned<sem::CallingConvention> _convention;
    pretty_diagnostics::Span _span;
    Signature _signature;
};

/** @brief A return statement, which always has a value. */
class Return final : public Node {
public:
    /**
     * @brief Constructs a `Return`, whose type is set later by the `sem::TypeResolver`.
     *
     * @param expression The value to return.
     * @param span The span of the statement in the source.
     */
    Return(std::unique_ptr<Node>&& expression, pretty_diagnostics::Span span) :
        _expression(std::move(expression)),
        _span(std::move(span)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the statement in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /**
     * @brief Returns the return type of the function around the statement.
     *
     * @throws std::bad_optional_access If the type isn't set yet.
     */
    [[nodiscard]] auto& type(this auto& self) { return self._type.value(); }

    /** @brief Sets the return type of the function around the statement. */
    void set_type(sem::Type type) { _type = std::move(type); }

    /** @brief Returns the value to return. */
    [[nodiscard]] auto& expression(this auto& self) { return self._expression; }

    /** @brief Sets the value to return. */
    void set_expression(std::unique_ptr<Node>&& node) { _expression = std::move(node); }

private:
    std::unique_ptr<Node> _expression;
    std::optional<sem::Type> _type;
    pretty_diagnostics::Span _span;
};

/** @brief An if statement with an optional `else` branch. */
class If final : public Node {
public:
    /**
     * @brief Constructs an `If`.
     *
     * @param condition Decides which branch is executed.
     * @param branch The statement or block that is executed if the condition is true.
     * @param next The statement or block that is executed if the condition is false, or nullptr if there is no `else`.
     * @param span The span of the statement in the source.
     */
    If(std::unique_ptr<Node>&& condition,
       std::unique_ptr<Node>&& branch,
       std::unique_ptr<Node>&& next,
       pretty_diagnostics::Span span) :
        _condition(std::move(condition)),
        _span(std::move(span)),
        _branch(std::move(branch)),
        _next(std::move(next)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the statement in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the statement or block that is executed if the condition is true. */
    [[nodiscard]] auto& branch(this auto& self) { return self._branch; }

    /** @brief Returns the statement or block of the `else` branch, or nullptr if there is none. */
    [[nodiscard]] auto& next(this auto& self) { return self._next; }

    /** @brief Returns the condition. */
    [[nodiscard]] auto& condition(this auto& self) { return self._condition; }

    /** @brief Sets the condition. */
    void set_condition(std::unique_ptr<Node>&& condition) { _condition = std::move(condition); }

private:
    std::unique_ptr<Node> _condition;
    pretty_diagnostics::Span _span;
    std::unique_ptr<Node> _branch;
    std::unique_ptr<Node> _next;
};


/** @brief A while statement. */
class While final : public Node {
public:
    /**
     * @brief Constructs a `While`.
     *
     * @param condition Decides before each iteration whether the loop continues.
     * @param then The statement or block that is repeated.
     * @param span The span of the statement in the source.
     */
    While(std::unique_ptr<Node>&& condition, std::unique_ptr<Node>&& then, pretty_diagnostics::Span span) :
        _condition(std::move(condition)),
        _span(std::move(span)),
        _then(std::move(then)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the statement in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the statement or block that is repeated. */
    [[nodiscard]] auto& then(this auto& self) { return self._then; }

    /** @brief Returns the condition. */
    [[nodiscard]] auto& condition(this auto& self) { return self._condition; }

    /** @brief Sets the condition. */
    void set_condition(std::unique_ptr<Node>&& condition) { _condition = std::move(condition); }

private:
    std::unique_ptr<Node> _condition;
    pretty_diagnostics::Span _span;
    std::unique_ptr<Node> _then;
};

/** @brief A statement that assigns a new value to an existing variable. */
class Assign final : public Node {
public:
    /**
     * @brief Constructs an `Assign`.
     *
     * @param name The name of the variable.
     * @param expression The new value.
     * @param span The span of the statement in the source.
     */
    Assign(Identifier name, std::unique_ptr<Node>&& expression, pretty_diagnostics::Span span) :
        _expression(std::move(expression)),
        _span(std::move(span)),
        _name(std::move(name)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the statement in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the new value. */
    [[nodiscard]] auto& expression(this auto& self) { return self._expression; }

    /** @brief Sets the new value. */
    void set_expression(std::unique_ptr<Node>&& node) { _expression = std::move(node); }

    /** @brief Returns the name of the variable. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

private:
    std::unique_ptr<Node> _expression;
    pretty_diagnostics::Span _span;
    Identifier _name;
};

/** @brief The type `auto`, with which a variable takes the type of its initial value. */
struct Auto final { };

/** @brief The type that is written for a variable: a type, or `auto`. */
struct VariableType final : std::variant<sem::Type, Auto> {
    using variant::variant;
};

/** @brief The declaration of a variable, which always has a type and an initial value. */
class Variable final : public Node {
public:
    /**
     * @brief Constructs a `Variable`.
     *
     * @param name The name of the variable.
     * @param type The written type of the variable, with the span that includes the `@`.
     * @param is_mutable Whether the variable is declared with `mut`, so it can be changed later.
     * @param expression The initial value.
     * @param span The span of the declaration in the source.
     */
    Variable(Identifier name,
             pretty_diagnostics::Spanned<VariableType> type,
             const bool is_mutable,
             std::unique_ptr<Node>&& expression,
             pretty_diagnostics::Span span) :
        _type(std::move(type)),
        _expression(std::move(expression)),
        _span(std::move(span)),
        _name(std::move(name)),
        _is_mutable(is_mutable) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the declaration in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the initial value. */
    [[nodiscard]] auto& expression(this auto& self) { return self._expression; }

    /** @brief Sets the initial value. */
    void set_expression(std::unique_ptr<Node>&& node) { _expression = std::move(node); }

    /** @brief Returns the written type of the variable, with the span that includes the `@`. */
    [[nodiscard]] auto& type(this auto& self) { return self._type; }

    /** @brief Returns the name of the variable. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

    /** @brief Returns whether the variable is declared with `mut`, so it can be changed later. */
    [[nodiscard]] bool is_mutable() const { return _is_mutable; }

private:
    pretty_diagnostics::Spanned<VariableType> _type;
    std::unique_ptr<Node> _expression;
    pretty_diagnostics::Span _span;
    Identifier _name;
    bool _is_mutable;
};

/** @brief A function call, which can be a statement or a part of an expression. */
class Call final : public Node {
public:
    /**
     * @brief Constructs a `Call`.
     *
     * @param name The name of the called function.
     * @param arguments The arguments in the order of the parameters.
     * @param span The span of the call in the source.
     */
    Call(Identifier name, std::vector<std::unique_ptr<Node>>&& arguments, pretty_diagnostics::Span span) :
        _arguments(std::move(arguments)),
        _span(std::move(span)),
        _name(std::move(name)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the call in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the arguments in the order of the parameters. */
    [[nodiscard]] auto& arguments(this auto& self) { return self._arguments; }

    /** @brief Returns the name of the called function. */
    [[nodiscard]] auto& name(this auto& self) { return self._name; }

private:
    std::vector<std::unique_ptr<Node>> _arguments;
    pretty_diagnostics::Span _span;
    Identifier _name;
};

/** @brief A literal, which is a number, a character, a text, `true` or `false`. */
class Immediate final : public Node {
public:
#define IMMEDIATE_KIND_TYPES \
    X(Integer)               \
    X(Floating)              \
    X(Character)             \
    X(Boolean)               \
    X(Text)

    /** @brief The kinds of literals. */
    enum class Kind {
#define X(element) element,
        IMMEDIATE_KIND_TYPES
#undef X // NOLINT(readability-trailing-comma)
    };

public:
    /**
     * @brief Constructs an `Immediate`, whose type is set later by the `sem::TypeResolver`.
     *
     * @param value The token of the literal.
     * @param kind The kind of the literal.
     * @param span The span of the literal in the source.
     */
    Immediate(front::Token value, const Kind kind, pretty_diagnostics::Span span) :
        _span(std::move(span)),
        _value(std::move(value)),
        _kind(kind) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the literal in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the token of the literal. */
    [[nodiscard]] auto& value(this auto& self) { return self._value; }

    /** @brief Returns the kind of the literal. */
    [[nodiscard]] auto& kind(this auto& self) { return self._kind; }

    /** @brief Checks if the literal is a number, which a character is as well. */
    [[nodiscard]] bool is_numeric() const {
        return _kind == Kind::Integer || _kind == Kind::Floating || _kind == Kind::Character;
    }

    /**
     * @brief Returns the type of the literal.
     *
     * @throws std::bad_optional_access If the type isn't set yet.
     */
    [[nodiscard]] auto& type(this auto& self) { return self._type.value(); }

    /** @brief Sets the type of the literal. */
    void set_type(sem::Type type) { _type = std::move(type); }

private:
    std::optional<sem::Type> _type;
    pretty_diagnostics::Span _span;
    front::Token _value;
    Kind _kind;
};

/** @brief An operation with two operands (e.g. `x + y`). */
class Binary final : public Node {
public:
    // clang-format off
#define BINARY_OPERATOR_TYPES(X) \
    X(Add,          Arithmetic)  \
    X(Sub,          Arithmetic)  \
    X(Mul,          Arithmetic)  \
    X(Div,          Arithmetic)  \
    X(WrappingAdd,  Arithmetic)  \
    X(WrappingSub,  Arithmetic)  \
    X(WrappingMul,  Arithmetic)  \
    X(GreaterThan,  Comparison)  \
    X(LessThan,     Comparison)  \
    X(GreaterEqual, Comparison)  \
    X(LessEqual,    Comparison)  \
    X(Equal,        Comparison)  \
    X(NotEqual,     Comparison)  \
    X(And,          Logical)     \
    X(Or,           Logical)

#define BINARY_OPERATOR_CATEGORIES(X) \
    X(Arithmetic, arithmetic)         \
    X(Comparison, comparison)         \
    X(Logical,    logical)
    // clang-format on

    /** @brief The operators that have two operands. */
    enum class Operator {
#define X(element, category) element,
        BINARY_OPERATOR_TYPES(X)
#undef X // NOLINT(readability-trailing-comma)
    };

    /** @brief The kinds of operators, which determine the types of the operands and the result. */
    enum class OperatorCategory {
#define X(category, function_name) category,
        BINARY_OPERATOR_CATEGORIES(X)
#undef X
        Unknown,
    };

public:
    /**
     * @brief Constructs a `Binary`, whose types are set later by the `sem::TypeResolver`.
     *
     * @param left The left operand.
     * @param op The operator.
     * @param right The right operand.
     * @param span The span from the left to the right operand.
     */
    Binary(std::unique_ptr<Node>&& left,
           const Operator op,
           std::unique_ptr<Node>&& right,
           pretty_diagnostics::Span span) :
        _span(std::move(span)),
        _left(std::move(left)),
        _right(std::move(right)),
        _op(op) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the operation in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the operator. */
    [[nodiscard]] auto& op(this auto& self) { return self._op; }

    /**
     * @brief Returns the type that both operands have.
     *
     * @throws std::bad_optional_access If the type isn't set yet.
     */
    [[nodiscard]] auto& op_type(this auto& self) { return self._op_type.value(); }

    /** @brief Sets the type that both operands have. */
    void set_op_type(sem::Type type) { _op_type = std::move(type); }

    /** @brief Returns the right operand. */
    [[nodiscard]] auto& right(this auto& self) { return self._right; }

    /** @brief Sets the right operand. */
    void set_right(std::unique_ptr<Node>&& node) { _right = std::move(node); }

    /** @brief Returns the left operand. */
    [[nodiscard]] auto& left(this auto& self) { return self._left; }

    /** @brief Sets the left operand. */
    void set_left(std::unique_ptr<Node>&& node) { _left = std::move(node); }

    /**
     * @brief Returns the type of the result, which differs from the one of the operands if the operator is a
     * comparison.
     *
     * @throws std::bad_optional_access If the type isn't set yet.
     */
    [[nodiscard]] auto& result_type(this auto& self) { return self._result_type.value(); }

    /** @brief Sets the type of the result. */
    void set_result_type(sem::Type type) { _result_type = std::move(type); }

    /**
     * @brief Returns the category of an operator.
     *
     * @param op The operator.
     * @return The category.
     */
    [[nodiscard]] static constexpr OperatorCategory category(const Operator op) {
        switch (op) {
#define X(name, category) \
    case Operator::name: return OperatorCategory::category;
            BINARY_OPERATOR_TYPES(X) // NOLINT(bugprone-branch-clone)
#undef X
        }
        return OperatorCategory::Unknown;
    }

    // Generates two checks for each category, one for any operator and one for the operator of this node
    // (e.g. `is_arithmetic(op)` and `is_arithmetic()`).
#define X(category_name, function_name)                                         \
    [[nodiscard]] static constexpr bool is_##function_name(const Operator op) { \
        return category(op) == OperatorCategory::category_name;                 \
    }                                                                           \
                                                                                \
    [[nodiscard]] constexpr bool is_##function_name() const {                   \
        return is_##function_name(_op);                                         \
    }
    BINARY_OPERATOR_CATEGORIES(X)
#undef X

    /** @brief Checks if the operator wraps around instead of stopping the program, such as `+%`. */
    [[nodiscard]] constexpr bool is_wrapping() const {
        return _op == Operator::WrappingAdd || _op == Operator::WrappingSub || _op == Operator::WrappingMul;
    }

private:
    std::optional<sem::Type> _result_type;
    std::optional<sem::Type> _op_type;
    pretty_diagnostics::Span _span;
    std::unique_ptr<Node> _left;
    std::unique_ptr<Node> _right;
    Operator _op;
};

/** @brief An operation with a single operand (e.g. `-x`). */
class Unary final : public Node {
public:
    /** @brief The operators that have a single operand. */
    enum class Operator {
        Negate, ///< `-`
        Plus,   ///< `+`
        Not,    ///< `not`
    };

public:
    /**
     * @brief Constructs a `Unary`, whose type is set later by the `sem::TypeResolver`.
     *
     * @param op The operator.
     * @param expression The operand.
     * @param span The span from the operator to the operand.
     */
    Unary(const Operator op, std::unique_ptr<Node>&& expression, pretty_diagnostics::Span span) :
        _expression(std::move(expression)),
        _span(std::move(span)),
        _op(op) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the operation in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the operator. */
    [[nodiscard]] auto& op(this auto& self) { return self._op; }

    /** @brief Returns the operand. */
    [[nodiscard]] auto& expression(this auto& self) { return self._expression; }

    /** @brief Sets the operand. */
    void set_expression(std::unique_ptr<Node>&& node) { _expression = std::move(node); }

    /**
     * @brief Returns the type of the result, which is also the one of the operand.
     *
     * @throws std::bad_optional_access If the type isn't set yet.
     */
    [[nodiscard]] auto& result_type(this auto& self) { return self._result_type.value(); }

    /** @brief Sets the type of the result. */
    void set_result_type(sem::Type type) { _result_type = std::move(type); }

private:
    std::optional<sem::Type> _result_type;
    std::unique_ptr<Node> _expression;
    pretty_diagnostics::Span _span;
    Operator _op;
};

/**
 * @brief The conversion of a value to another type.
 *
 * It's either written in the source (e.g. `@u8(value)`) or inserted by the `sem::TypeResolver`.
 */
class Cast final : public Node {
public:
    /**
     * @brief Constructs a `Cast`.
     *
     * @param expression The value to convert.
     * @param from The type of the value.
     * @param to The type to convert to, with the span where it's written or else the one of the value.
     * @param span The span of the cast in the source.
     */
    Cast(std::unique_ptr<Node>&& expression,
         sem::Type from,
         pretty_diagnostics::Spanned<sem::Type> to,
         pretty_diagnostics::Span span) :
        _to(std::move(to)),
        _expression(std::move(expression)),
        _from(from),
        _span(std::move(span)) { }

    /**
     * @brief Constructs a `Cast`, where the type of the value is set later by the `sem::TypeResolver`.
     *
     * @param expression The value to convert.
     * @param to The type to convert to, with the span that includes the `@`.
     * @param span The span of the cast in the source.
     */
    Cast(std::unique_ptr<Node>&& expression, pretty_diagnostics::Spanned<sem::Type> to, pretty_diagnostics::Span span) :
        _to(std::move(to)),
        _expression(std::move(expression)),
        _span(std::move(span)) { }

    /** @brief Calls the `visit()` of the visitor that belongs to this node. */
    void accept(Visitor& visitor) override { visitor.visit(*this); }

    /** @brief Returns the span of the cast in the source. */
    [[nodiscard]] pretty_diagnostics::Span span() const override { return _span; }

    /** @brief Returns the value to convert. */
    [[nodiscard]] auto& expression(this auto& self) { return self._expression; }

    /**
     * @brief Returns the type of the value.
     *
     * @throws std::bad_optional_access If the type isn't set yet.
     */
    [[nodiscard]] auto& from(this auto& self) { return self._from.value(); }

    /** @brief Sets the type of the value. */
    void set_from(sem::Type type) { _from = std::move(type); }

    /** @brief Returns the type to convert to, with the span where it's written or else the one of the value. */
    [[nodiscard]] auto& to(this auto& self) { return self._to; }

private:
    pretty_diagnostics::Spanned<sem::Type> _to;
    std::unique_ptr<Node> _expression;
    std::optional<sem::Type> _from;
    pretty_diagnostics::Span _span;
};

/**
 * @brief Returns the name of a kind of identifier, as the `TreeView` shows it.
 *
 * @param kind The kind to describe.
 * @return The name of the kind (e.g. `Function`).
 */
std::string_view to_string(Identifier::Kind kind);

/**
 * @brief Returns the name of a kind of literal, as the `TreeView` shows it.
 *
 * @param kind The kind to describe.
 * @return The name of the kind (e.g. `Integer`).
 */
std::string_view to_string(Immediate::Kind kind);

/**
 * @brief Returns the name of an operator with two operands, as the `TreeView` shows it.
 *
 * @param op The operator to describe.
 * @return The name of the operator (e.g. `Add`).
 */
std::string_view to_string(Binary::Operator op);

/**
 * @brief Returns the name of an operator with one operand, as the `TreeView` shows it.
 *
 * @param op The operator to describe.
 * @return The name of the operator (e.g. `Negate`).
 */
std::string_view to_string(Unary::Operator op);
} // namespace arkoi::ast

namespace std {
template <>
struct formatter<arkoi::ast::Identifier::Kind> : TextFormatter<arkoi::ast::Identifier::Kind> { };

template <>
struct formatter<arkoi::ast::Immediate::Kind> : TextFormatter<arkoi::ast::Immediate::Kind> { };

template <>
struct formatter<arkoi::ast::Binary::Operator> : TextFormatter<arkoi::ast::Binary::Operator> { };

template <>
struct formatter<arkoi::ast::Unary::Operator> : TextFormatter<arkoi::ast::Unary::Operator> { };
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
