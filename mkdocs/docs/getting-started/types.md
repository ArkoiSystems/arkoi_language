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
mut total @u64 = 10
total = total + 1
```

A number with a point next to an integer stays an `@f64` instead, and the integer is converted to it. That only happens by itself if the integer loses nothing, so an `@s64` needs a conversion:

```arkoi
a @s32 = 3
b @auto = a * 1.5        # 4.5, an f64
g @s64 = 3
h @auto = g * 1.5        # Error: an s64 can lose digits as an f64
h @auto = @f64(g) * 1.5  # Fine
```

If nothing determines the type, as in `300 == 300` or `count @auto = 300`, the number gets a default type:

- an integer gets `@s32`
- a floating-point number gets `@f64`
- a character gets `@u8`

An integer that doesn't fit into `@s32` is an error then, and needs a conversion that gives it a larger type:

```arkoi
a @auto = 5000000000       # Error: it doesn't fit into an s32
b @auto = @s64(5000000000) # Fine
```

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

A value is converted by itself if another type is expected, for example in a declaration, an assignment, an argument or a returned value. This only happens if the expected type can represent every value of it:

```arkoi
small @u8 = 200
wide @s32 = small        # every @u8 fits into a @s32
ratio @f64 = wide        # every @s32 fits into a @f64
count @s32 = ratio       # error: a @f64 can lose its value as a @s32
count @s32 = @s32(ratio) # written, so the fraction is removed
```

| From | Converted by itself to |
| --- | --- |
| Unsigned integer | A larger integer, which can also be signed |
| Signed integer | A larger signed integer |
| Integer | `@f32` up to 16 bits, and `@f64` up to 32 bits, as larger ones can lose digits |
| `@f32` | `@f64` |
| `@bool` | Every number, where `true` is `1` and `false` is `0` |

For now, every number is also a condition by itself, in `if` and `while` and as an operand of `and`, `or` and `not`. Zero is `false`, and everything else is `true`.

Every other conversion between numbers and booleans has to be [written with the type](#conversions-with-a-type):

| From | To | Result |
| --- | --- | --- |
| Integer | Smaller integer, or one with another sign | The same value, which must fit into the type |
| Integer | Floating-point | The nearest number that can be represented |
| Floating-point | Integer | The fractional part is removed, so `-2.9` becomes `-2`, and the rest must fit into the type |
| Floating-point | Smaller floating-point | The nearest number that can be represented, which must not be too large for the type |
| Number | `@bool` | `false` for zero, and `true` for everything else |

If the value doesn't fit, the program stops. It writes where the conversion is to stderr and exits with the code `101`:

```text
main.ark:4:12: The value doesn't fit into @u8
```

So `@u8(value)` stops if `value` is `300` or `-1`, and `@s32(ratio)` stops if `ratio` is too large or NaN. Infinity and NaN fit into `@f32`, as both exist there too.

## Types of operations

An arithmetic operation has the type of the operand that can represent every value of the other one, which is also the type of its result. So a `@u8` and a `@s32` are calculated as `@s32`, and two `@u8` as `@u8`. A boolean is calculated as the other operand, and two booleans as `@s32`.

If neither type can represent every value of the other, such as `@s32` and `@u32`, one of them has to be converted:

```arkoi
total @s64 = @s64(signed) + unsigned
```

If the result of an addition, a subtraction, a multiplication, a division or a negation doesn't fit into its type, the program stops like with a conversion. So `a + b` stops if both are `200` as a `@u8`, `a * b` if both are `16`, and `-value` and `value / -1` stop if `value` is the smallest `@s32`:

```text
main.ark:7:12: The sum doesn't fit into @u8
```

A division by zero stops too, with the message `Division by zero`, and a division by the literal `0` is already an error while compiling. Floating-point numbers don't stop, as they become infinity or NaN instead.

`+%`, `-%` and `*%` wrap around on purpose instead of stopping, so only the bits that fit into the type are kept. They only work with integers, and `0 -% value` negates with wrapping around:

```arkoi
next @u8 = @u8(255) +% 1    # 0
hash = hash *% 16777619     # keeps the lower 32 bits of a @u32
```

Only a type with negative values can be negated, so a `@u8` has to be converted to a signed type first:

```arkoi
opposite @s16 = -@s16(count)
```

A comparison uses the same type, or a larger one that can represent every value of both operands, so it always gives the right answer. A `@s32` and a `@u32` are compared as `@s64`, so `-1 < 1` is true for them. No integer holds every value of a signed integer and a `@u64`, so the sign of the signed one is checked first: a negative value is smaller than every `@u64`, and the other ones are compared as `@u64`. A floating-point number and a 64-bit integer are compared as `@f64`, which can't hold every 64-bit integer, so `9007199254740993 > 9007199254740992.0` would be false after rounding. If the rounded integer equals the floating-point number, they're compared as integers too, which gives the right answer.

A comparison always has the result `@bool`. The result of an operation is only converted afterwards, so this is an integer division:

```arkoi
half @f64 = 7 / @s32(2) # 3.0
```
