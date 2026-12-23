# Functions

Functions are the main abstraction. They define executable behavior, take typed parameters, and return a typed value.

## Basic form

```arkoi
fun main() @u64:
    return 0
```

Every program starts with the function `main`. It has no parameters and returns an integer, which is the exit code of the program.

## Parameters

Parameters are declared with a name and a type.

```arkoi
fun factorial_recursive(n @u32) @u32:
    if n <= 1:
        return 1
    return n * factorial_recursive(n - 1)
```

Multiple parameters are separated by commas.

```arkoi
fun add(lhs @s32, rhs @s32) @s32:
    return lhs + rhs
```

## Return values

Every function has an explicit return type annotation, and every path through it must [return a value](control-flow.md#return).

```arkoi
fun ok(foo1 @f64) @bool:
    return foo1 > 0.0
```

## Calling functions

Functions are called by name with parentheses and comma-separated arguments.

```arkoi
return test1(4, 5.0)
```

A call needs exactly as many arguments as the function has parameters. It can also be a statement on its own, where the returned value is ignored.

## Calling conventions

A calling convention decides how a function receives its arguments and returns its value. It's written in brackets after `fun`:

```arkoi
fun[c] add(lhs @s32, rhs @s32) @s32:
    return lhs + rhs
```

- `arkoi` is the default. It currently follows the same rules as `c`, but they can change in later versions, so code in other languages shouldn't rely on them.
- `c` follows the System V ABI for x86-64, which C uses on Linux. `main` always uses `c`, as the start of the program calls it like a function of C.

Functions of both conventions can call each other.

### Calling from C

A function with `c` keeps its name in the object file, so a C program can call it. Functions with `arkoi` get the prefix `arkoi_` instead, so their names can't collide with the ones of C. For the same reason, a function with `c` can't be called `_start` or start with `arkoi_`.

A file without `main` can be compiled to an object file and linked into a C program:

```arkoi
# library.ark
fun[c] add(lhs @s32, rhs @s32) @s32:
    return lhs + rhs
```

```c
// main.c
#include <stdint.h>

int32_t add(int32_t lhs, int32_t rhs);

int main(void) {
    return add(40, 2) == 42 ? 0 : 1;
}
```

```bash
arkoi library.ark --assemble-only --output library.o
cc main.c library.o -o program
```

### Calling C functions

A function of C, such as one of libc, is declared with `extern`. The declaration has the signature of the function, but no block, as the function is defined elsewhere. It always names its calling convention:

```arkoi
extern fun[c] puts(text @*u8) @s32
extern fun[c] sqrt(x @f64) @f64

fun[c] main() @s32:
    if sqrt(16.0) != 4.0:
        return 1
    puts("Hello world")
    return 0
```

A parameter of the type `const char*` is a `@*u8` in Arkoi, so a [text](syntax.md#texts) can be passed to it directly.

Every program is linked with libc, so its functions can be called directly. Functions of other libraries need `-l` with the name of the library, such as `-lm` for the mathematical functions:

```bash
arkoi program.ark -lm --run
```

The compiler trusts the declaration: if the parameters or the return type don't match the function, the program behaves in an undefined way. A program built with [`--no-libc`](cli.md) can't call the functions of libc.
