# Language rules

This page records the rules that define Arkoi’s behavior.

## Naming

- Identifiers name functions, variables, and parameters.
- Type names are written with the `@` prefix in source code.
- Source files use the `.ark` extension.

## Typing

- Function parameters carry explicit type annotations.
- Variable declarations carry a type annotation, or `@auto` to take the type of their value. Only a variable can be `@auto`.
- Function return types carry explicit type annotations.
- A number gets its type from its place in the program, or from a conversion such as `@u8(5)`. Otherwise a whole number is an `@s32` and a number with a point an `@f64`, and a whole number that doesn't fit into an `@s32` needs a conversion.
- A text has the type `@*u8`, and is the only kind of pointer for now.
- The page about [types](types.md) lists all types.

## Functions

- A program needs the function `main`, which has no parameters and returns an integer.
- `main` uses the calling convention `c`, and can't select another one.
- A function with the calling convention `c` can't be called `_start` or start with `arkoi_`, as these names belong to the start of the program and to the functions of Arkoi.
- A function with `extern` must name its calling convention and has no block. `main` can't be declared with `extern`, as the program starts with it.
- Functions can be called before they are defined.
- A call needs exactly as many arguments as the function has parameters.

## Scope

- Each function introduces a new scope.
- Variables live within the block where they are declared.
- A variable can have the same name as one of an outer scope. Its initial value can still use the outer one, but never the variable itself.
- Parameters are available throughout the function body.

## Changing values

- A variable can only get a new value if it's declared with `mut`, such as `mut count @s32 = 0`.
- Parameters can't be changed. To change a value only inside of a function, copy it into a variable with `mut`.

## Control flow

- `if` starts a conditional branch.
- `else if` adds another conditional branch.
- `else` provides the fallback branch.
- `while` repeats its body while the condition remains true.
- `return` ends execution of the current function.
- Every path through a function must reach a `return`.

## Expressions and operators

- Arithmetic uses `+`, `-`, `*`, and `/`. `+%`, `-%` and `*%` wrap around instead of stopping the program if the result doesn't fit.
- Comparisons use `<`, `<=`, `>`, `>=`, `==`, and `!=`.
- Boolean logic uses `and`, `or` and `not`. The right side of `and` and `or` is only evaluated if the left side doesn't decide the result.
- The operands of `and`, `or` and `not` are converted to booleans, so a number is `true` unless it's zero.
- `-` and `+` can also be used in front of a single value.
- Operators only work on numbers and booleans, not on texts.
- Parentheses group expressions and control evaluation order.

## Precedence

From highest to lowest, operator precedence follows this order:

1. Parentheses
2. Unary `-` and `+`
3. Multiplication and division (`*`, `*%` and `/`)
4. Addition and subtraction (`+`, `-`, `+%` and `-%`)
5. Comparison
6. Equality
7. Boolean `not`
8. Boolean `and`
9. Boolean `or`

Operators with the same precedence are evaluated from left to right.

## Conversion

Values are converted automatically if another type is expected and it can represent every value of them. Other conversions are written with the type, such as `@u8(value)`. Numbers in the source code must be representable as their type instead. A text is never converted, and nothing is converted to a text. See [type conversion](types.md#type-conversion) for the details.

## Style rules

- Use four spaces per level to define blocks.
- Keep function bodies direct and readable.
