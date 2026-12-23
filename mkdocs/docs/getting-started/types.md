# Types

Arkoi uses explicit types in declarations, parameters, and return annotations. The type system is focused on primitives that map cleanly to compiler output.

## Primitive types

| Type | Values |
| --- | --- |
| `@s8`, `@s16`, `@s32`, `@s64` | Signed integers with 8, 16, 32 or 64 bits |
| `@u8`, `@u16`, `@u32`, `@u64` | Unsigned integers with 8, 16, 32 or 64 bits |
| `@ssize`, `@usize` | Signed and unsigned integers with the size of an address (64 bits) |
| `@f32`, `@f64` | Floating-point numbers with 32 or 64 bits |
| `@bool` | `true` or `false` |

## Texts

`@*u8` is a pointer to `u8`, the type of a [text](syntax.md#texts). It's the address of the bytes of the text, which end with a zero byte, just like a `const char*` in C:

```arkoi
extern fun[c] puts(text @*u8) @s32

fun main() @s32:
    greeting @*u8 = "Hello world"
    puts(greeting)
    return 0
```

A text can be stored in a variable, passed as an argument and returned, but it can't be used with operators or converted to another type. Other pointers don't exist yet.

!!! note
    `@*u8` is only the type of texts until Arkoi has its own type for them, which knows their length and is always valid UTF-8.

## Typed variables

Variables declare their type next to the name.

```arkoi
count @s32 = 10
ratio @f64 = 2.5
ready @bool = true
```

## Typed parameters

Function parameters also carry type annotations.

```arkoi
fun calling_convention(a @u32, b @u32) @u32:
    return a + b
```

## The type of a number

A number in the source code has no type on its own. It gets the type that is expected at its place, for example the one of the variable, the parameter or the returned value:

```arkoi
count @u8 = 200
ratio @f32 = 1
```

Next to another operand, it gets the type of this operand. Here `1` is a `@u64`:

```arkoi
total @u64 = 10
total = total + 1
```

If nothing determines the type, as in `300 == 300`, the number gets a default type:

- an integer gets the smallest signed type that can represent it, or `@u64` if it's too large for `@s64`
- a floating-point number gets `@f64`
- a character gets `@u8`

A number must be representable as its type, otherwise it's an error. An integer can be used as a floating-point number, but not the other way around:

```arkoi
a @u8 = 256  # Error: the largest value of u8 is 255
b @u32 = -1  # Error: u32 can't represent negative numbers
c @s32 = 2.0 # Error: s32 can't represent floating-point numbers
d @f64 = 2   # Fine
```

This also applies to the type of another operand:

```arkoi
small @s8 = 1
large @s32 = small + 128 # Error: 128 can't be represented as s8
```

## Conversions with a type

A type followed by a value in parentheses converts the value to the type:

```arkoi
large @s32 = small + @s32(128)
third @f64 = @f64(1) / 3
count @s32 = @s32(ratio)
```

The type is the expected type of the value, like in a declaration. So a number in the parentheses gets the type directly and must fit into it: `@u8(300)` and `@s32(2.7)` are errors, and `@f64(7 / 2)` is `3.5`. Any other value is converted like described below.

## Type conversion

Values are converted automatically if another type is expected, for example in a declaration, an assignment, an argument or a returned value:

```arkoi
ratio @f64 = 2.9
count @s32 = ratio # 2
```

| From | To | Result |
| --- | --- | --- |
| Integer | Smaller integer | Only the lowest bits are kept, so `300` becomes `44` as a `@u8` |
| Integer | Floating-point | The nearest number that can be represented |
| Floating-point | Integer | The fractional part is removed, so `-2.9` becomes `-2` |
| Number | `@bool` | `false` for zero, and `true` for everything else |
| `@bool` | Number | `1` for `true` and `0` for `false` |

!!! warning
    The compiler doesn't warn if a conversion loses a part of the value. Only numbers in the source code are checked.

## Types of operations

The operands of an arithmetic operation or a comparison are converted to a common type:

1. If one of them is a floating-point number, the other one is converted to it. `@f64` is preferred over `@f32`.
2. Otherwise, `@bool` and integers with less than 32 bits become `@s32`.
3. If both are signed or both are unsigned, the larger type is used.
4. If only one is signed, the unsigned type is used, unless the signed type is larger.

!!! warning
    Because of the last rule, comparing a `@u32` with a negative `@s32` gives a surprising result: `-1` is converted to `4294967295`.

An arithmetic operation has this common type as its result, and a comparison always has `@bool`. The result is only converted afterwards, so this is an integer division:

```arkoi
half @f64 = 7 / @s32(2) # 3.0
```
