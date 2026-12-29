# Syntax reference

The syntax is centered on a few explicit rules: typed functions, typed variables, simple expressions, and structured control flow.

## Lexical shape

- Source files are plain text files with the `.ark` extension.
- Comments start with `#` and continue to the end of the line.
- Blocks are indented by four spaces per level. Tabs can't be used for this.
- Empty lines and lines with only a comment have no effect on blocks.

## Declarations

### Functions

Functions use `fun`, a name, a typed parameter list, and a return type annotation.

```arkoi
fun main() @u64:
    return 0
```

Parameters are written with a name followed by `@type`.

```arkoi
fun add(lhs @s32, rhs @s32) @s32:
    return lhs + rhs
```

### Variables

Variables are declared with an explicit type annotation. A variable can't be changed, unless it's declared with `mut` in front of its name.

```arkoi
flag @bool = true
count @s32 = 10
mut result @f32 = 0.0
```

With `@auto`, a variable takes the type of its value. A whole number is an `@s32` then, and a number with a point an `@f64`.

```arkoi
name @auto = "Arkoi"          # a @*u8
ratio @auto = 0.5             # an @f64
mut total @auto = count + 1   # the type of count
```

Assignments reuse the variable name without repeating the type.

```arkoi
result = result + 1.0
```

Parameters can't be changed either. To change a value only inside of a function, copy it into a variable with `mut`, which can have the same name:

```arkoi
fun digits(n @u32) @u32:
    mut n @u32 = n
    mut count @u32 = 1
    while n >= 10:
        n = n / 10
        count = count + 1
    return count
```

## Types

The language has signed integers (`@s8` to `@s64` and `@ssize`), unsigned integers (`@u8` to `@u64` and `@usize`), floating-point numbers (`@f32` and `@f64`) and `@bool`. The page about [types](types.md) describes all of them.

Types are explicit in declarations, parameters, and return annotations.

## Expressions

The language supports arithmetic, comparisons, logical operators, function calls, and explicit grouping with parentheses.

```arkoi
return (bar * foo2) + (foo2 < foo2)
```

The operators are:

- Arithmetic: `+`, `-`, `*`, `/`, and `+%`, `-%`, `*%`, which wrap around
- Comparison: `<`, `<=`, `>`, `>=`, `==`, `!=`
- Boolean: `and`, `or`

### Unary operators

A `-` negates a value. A `+` is allowed as well and keeps the value.

```arkoi
x @s32 = 5
y @s32 = -x
z @s32 = -(x + 1) * 2
```

A `not` turns `true` into `false` and the other way around. It binds weaker than a comparison, so `not x == 1` is `not (x == 1)`:

```arkoi
ready @bool = not finished
other @bool = not x == 1
```

Unary operators are applied before all other operators, so the last line negates the sum first and multiplies it afterwards.

## Control flow

Conditionals and loops are block-oriented.

```arkoi
if foo1 > 5.0:
    foo1 = 0.0
else if foo1 >= 10.0:
    foo1 = 20.0
else:
    foo1 = 21.0
```

```arkoi
while n != 0:
    result = result * n
    n = n - 1
```

`return` exits the current function.

Every path through a function must reach a `return`.

## Literals

### Integers

Integers can be written in four bases. An underscore between two digits makes long numbers easier to read.

```arkoi
decimal @s32 = 1_000_000
hexadecimal @u32 = 0xFF
octal @u32 = 0o17
binary @u32 = 0b1010_0101
negative @s32 = -42
```

A leading zero has no meaning, so `007` is `7`.

### Floating-point numbers

A floating-point number has a fractional part, an exponent or both. There must be a digit on both sides of the point.

```arkoi
fraction @f64 = 10.5
exponent @f64 = 1e-3
both @f64 = 2.5e10
```

The exponent of a hexadecimal number is a power of two and starts with `p`:

```arkoi
three @f64 = 0x1.8p1
```

### Characters

A character is the number of a single ASCII character, which is a `@u8` by default.

```arkoi
letter @u8 = 'a'
newline @u8 = '\n'
```

The escape sequences are `\n`, `\t`, `\r`, `\0`, `\\`, `\'` and `\"`.

### Texts

A text is written between double quotes and ends at the closing quote on the same line. It can contain any UTF-8 and the same escape sequences as a character, except for `\0`:

```arkoi
greeting @*u8 = "Hello world"
quoted @*u8 = "Grüße, \"Welt\"\n"
```

Its type is `@*u8`, the address of its bytes, which end with a zero byte as C expects. So a text can't contain a zero byte, as C would end it there. For now, texts are only meant for the [functions of C](functions.md#calling-c-functions).

### Booleans

The two values of `@bool` are `true` and `false`.

### Conversions

A type followed by a value in parentheses converts the value to the type:

```arkoi
count @s32 = @s32(ratio)
wide @u64 = @u64(5)
third @f64 = @f64(1) / 3
```

The type is the expected type of the value, like in a declaration, so a number in the parentheses gets it directly. See [the type of a number](types.md#the-type-of-a-number) for the exact rules.

## Example shape

This is a representative minimal program:

```arkoi
fun main() @s32:
    return 0
```

The [examples](examples.md) show larger programs, which use functions, recursion, loops, branches and floating-point numbers.
