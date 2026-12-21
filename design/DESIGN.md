# The design of Arkoi

What Arkoi should become, and the decisions behind it from 2026-12-21. The order of the work is in [ROADMAP.md](../ROADMAP.md). A decision can still change until it's implemented, and the docs only describe what already works.

## Vision

**Rust's ideas, Python's look, C's speed.**

- **For whom:** other people should use Arkoi one day. If goals conflict, a clear and stable language wins over an interesting compiler.
- **Rust's ideas:** automatic cleanup, visible errors and no dangling references, but without writing lifetimes.
- **Python's look:** little punctuation, words instead of symbols, and blocks by indentation.
- **C's speed:** no garbage collector and no hidden costs. This is about the language. The own optimizer won't reach GCC for a long time, so we don't advertise it.
- **First real program:** Arkoi's own compiler. It decides which features are needed.
- **Backend:** our own, for x86-64 Linux. Other platforms come after self-hosting.
- **First release:** when ownership works, as Arkoi looks like many other small languages before that.

## Variables and types

```arkoi
limit @s32 = 10            # can't be changed
name @auto = "Arkoi"       # the type is inferred
count @mut s32 = 0
count += 1
```

- Every declaration has an `@`, followed by a type or `auto`. A mistyped name in an assignment therefore stays an error.
- Variables can't be changed, unless they are `mut`.
- Functions always write the types of their parameters and results.

## Numbers

- Only conversions without loss happen by themselves, such as `u8` to `s32`. All others are written out.
- A calculation that doesn't fit into its type stops the program with a message, at every optimization level. Separate operators wrap around on purpose.

## Operators and control flow

- `and`, `or` and `not` are used instead of `&&`, `||` and `!`. `else if` stays.
- `!` only means "pass the failure on".
- `loop:` is the endless loop, with `break` and `continue`.
- `value ?? return false` leaves early if there is no value.

## Own types

```arkoi
enum Node:
    number(value @s64)
    negate(inner @Box[Node])
    end

match node:
    number(value): print(value)
    negate(inner): visit(inner)
    end:           return

if node is number(value):
    print(value)
```

- Enums can carry data. `match` must cover every case, and `if value is pattern:` looks for a single one.
- `?T` is a value that can be missing.

## Methods

```arkoi
fun File.size(self @&) @usize:
fun File.flush(self @&mut) !IOFail:

file.flush()!
buffer @auto = move(file).into_buffer()!
```

- Methods are called with a dot, which borrows the value by itself. Only giving up ownership is visible.
- `self` doesn't repeat its type.

## Modules

```arkoi
import front.scanner
from front.token import Token, TokenKind

pub fun scan(text @string_view) @List[Token]:
```

- Every file is a module, and its path is its name.
- Everything is private, unless it's marked with `pub`.

## Failures

```arkoi
failure ParseFail:
    unexpected(line @u32, got @string)
    end_of_file

fun parse(text @string_view) !ParseFail @Program:

program @auto = parse(text)!
```

- A failure is part of the signature and can carry data. `!` passes it on, and `handle failure:` handles it.

## Ownership and references

Every value has one owner and is cleaned up automatically. Code without `unsafe` never has a dangling reference, because of three rules:

1. **Whatever contains a reference follows the rules of a reference.** It can't outlive what it points to.
2. **One writer or many readers.** The owner is locked until the last use of the reference.
3. **Nobody writes lifetimes.** A result that contains references belongs to `self` in a method, and to all reference parameters otherwise.

The consequences:

- A function that changes `self` and returns something with a reference locks `self` for as long as the result is used. Values that live long, such as tokens, store positions instead.
- Graphs and values that refer to each other use ids into a pool. This is the most inconvenient case, mainly for user interfaces and games.
- `Shared[T]` counts its owners and is read only, so circles can't be created.
- Global variables can't be changed outside of `unsafe`.
- The arguments of a call are evaluated before its `self` is locked.

The rules were tested with three parts of the compiler, see [borrowing](borrowing/README.md). Loosening them later breaks no programs, but tightening them would.

## Generics

- `List[T]` is compiled separately for each type. Interfaces say what `T` must be able to do, so mistakes are reported where the generic code is used.

## Text

- `string` owns its text and can grow. `string_view` points to text that belongs to someone else, and is the type of a text literal.

## C and the runtime

```arkoi
extern fun[c] puts(text @*u8) @s32

pub fun[c] add(a @s32, b @s32) @s32:
    return a + b
```

- The calling convention is part of the function, and `extern` marks a function that's defined elsewhere.
- Programs are linked with libc, but normal programs only use Arkoi's own library.
- As soon as ownership exists, calling a C function needs an `unsafe` block.

## Main

```arkoi
fun main():              # exits with 0
fun main() @s32:         # exits with the result
fun main() !IOFail:      # a failure is printed and exits with 1
```

## Still open

- The names of the explicit conversions and of the operators that wrap around
- How several results are written, such as `(SymbolId, bool)`
- The type of a literal next to a variable, as in `a * 1.5` if `a` is an integer
- Whether a character is its own type, and how it handles Unicode
- What happens if there is no memory left. Stopping the program is simpler, and the 1.0 draft makes it a failure.
- How a function can name the owner of its result, in case rule 3 is too strict too often

## The 1.0 draft

The branch `docs_rework` contains an earlier draft of a complete specification. It's a source of ideas, but no target, and it differs from the decisions above in several places.
