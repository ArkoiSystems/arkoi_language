# The design of Arkoi

What Arkoi should become, and the decisions behind it from 2026-12-21. The order of the work is in [ROADMAP.md](../ROADMAP.md). A decision can still change until it's implemented, and the docs only describe what already works.

## Vision

**Rust's ideas, Python's look, C's speed.**

- **For whom:** other people should use Arkoi one day. If goals conflict, a clear and stable language wins over an interesting compiler.
- **Rust's ideas:** automatic cleanup, visible errors and no dangling references, but without writing lifetimes.
- **Python's look:** words instead of symbols, blocks by indentation, and each remaining symbol has a single meaning.
- **C's speed:** no garbage collector and no hidden costs. This is about the language. The own optimizer won't reach GCC for a long time, so we don't advertise it.
- **First real program:** Arkoi's own compiler. It decides which features are needed.
- **Backend:** our own, for x86-64 Linux. Other platforms come after self-hosting.
- **First release:** when ownership works, as Arkoi looks like many other small languages before that.

## Variables and types

```arkoi
limit @s32 = 10                  # can't be changed
name @auto = "Arkoi"             # the type is inferred
count @mut s32 = 0
count += 1

INDENTATION_STEP @const usize = 4
```

- Every declaration has an `@`, followed by a type or `auto`. A mistyped name in an assignment therefore stays an error.
- With `auto`, a whole number is an `s32` and a number with a point an `f64`. A number that doesn't fit needs a type.
- Variables can't be changed, unless they are `mut`. The value of a `const` is known while compiling, and it can also be used outside of functions.

## Functions

```arkoi
fun open(path @string_view, create @bool = false) @File fails FileFail:
fun divide(a @s32, b @s32) @(quotient @s32, rest @s32):
    return a / b, a % b

file @auto = open("a.txt", create = true)!
quotient, rest @auto = divide(7, 2)
```

- `@` marks every type, also the one of the result. The types of parameters and results are always written.
- Arguments can be named, and parameters can have a default value.
- Several results are a tuple with names, which can be taken apart or kept, as in `result.rest`.
- Ignoring a result is a warning if the function changes nothing, as the call is pointless then, such as `tokens.is_empty()`. A function with a `mut` or `own` parameter and a C function can be called without using the result.
- Ignoring a failure is always an error.
- A function without a name is written the same way, with `fun`, its types and `return`. It can read the variables around it, but not change them:

```arkoi
tokens.sort(by = fun(token @Token) @usize: return token.span.start)
```

## Borrowing in signatures and calls

| | Parameter | Call |
|---|---|---|
| Only reads the value | `file @File` | `inspect(file)` |
| Changes the value | `file @mut File` | `clear(mut file)` |
| Takes the value | `file @own File` | `close(move(file))` |

- `mut` always means that something can be changed. A function that passes its `mut` parameter on writes it as well, so every call shows its changes.
- `ref` is needed for fields, results and local references: `source @ref Source`, `current @auto = ref blocks[id]`.
- A parameter is never an own copy. To change a value only inside of the function, create a variable from it.
- A loop borrows its elements. `for token in tokens` copies nothing, and `for token in mut tokens` can change them.
- Methods are the exception. `file.flush()` borrows `file` by itself, also if it changes it.

## Copying and moving

```arkoi
b @auto = a                      # copies, if a owns nothing
other @auto = copy(text)
other @auto = move(text)         # text can't be used anymore
```

- Numbers and structs that only contain such values are copied by themselves. Everything that owns something needs one of the two words.
- Returning a local variable moves it without the word.

## Numbers

```arkoi
small @u8 = u8(large)            # stops the program if it doesn't fit
small @u8 = large.wrap(u8)       # cuts off bits
small @?u8 = large.fit(u8)       # none if it doesn't fit
```

- Only conversions without loss happen by themselves, such as `u8` to `s32`. The type is a function for all others. It always checks the range, but cuts off a fraction, so `s32(2.9)` is `2`.
- If neither type fits into the other, such as `s32` and `u32`, they can be compared, but not calculated with. A comparison always gives the right answer.
- Dividing two integers gives an integer, so `7 / 2` is `3`, and `-7 / 2` is `-3`.
- Suffixes such as `5@u8` are removed, as `u8(5)` does the same. A literal that doesn't fit is still an error while compiling.
- A calculation that doesn't fit into its type stops the program with a message, at every optimization level. `+%`, `-%` and `*%` wrap around on purpose.

A literal gets its type from the other operand:

```arkoi
a @s32 = 3
b @auto = a * 1.5                # 4.5, an f64

c @u8 = 200
d @auto = c + 5                  # a u8, stops the program if it doesn't fit
e @auto = c + 300                # error: 300 doesn't fit into a u8

g @s64 = 3
h @auto = g * 1.5                # error: an s64 can lose digits as an f64
h @auto = f64(g) * 1.5           # 4.5
```

- A whole number gets the type of the other operand, and a number with a point becomes an `f64` next to an integer. The integer is then converted, which must be possible without loss.
- A literal never makes the type larger, as the type of a calculation would otherwise depend on the size of a number in it.

## Operators and control flow

```arkoi
for i in 0..10:                  # 0 to 9
    if i == 3: continue
    print("{i}")

part @auto = numbers[2..5]
last @auto = numbers.last()      # none if the list is empty
line @auto = next_line() ?? return false
limit @s32 = 10 if small else 100
```

- `and`, `or` and `not` are used instead of `&&`, `||` and `!`. `else if` stays.
- `a if condition else b` chooses between two values. A normal `if` or `match` has no value.
- `loop:` is the endless loop, with `break` and `continue`. `pass` is an empty block.
- Ranges use dots, and don't include their end.
- A position can have any integer type and is always checked. A negative one is never valid, so methods such as `last()` are used to count from the end.
- `value ?? other` replaces a missing value, or leaves early with `return`, `break` or `continue`.

## Own types

```arkoi
struct Counts:
    lines @usize = 0
    words @usize = 0

fun Counts.add(self @mut, line @string_view):
    self.lines += 1

enum Node:
    number(value @s64)
    negate(inner @Box[Node])
    end

match node:
    .number(value): print("{value}")
    .negate(inner): visit(inner)
    .end:           return

if node is .number(value):
    print("{value}")
```

- A struct is created like a function call, `Counts(lines = 3)`, with the defaults of its fields.
- Methods are written outside of the struct, together with the name of the type. `self` doesn't repeat its type.
- A function without `self` belongs to the type, such as `fun File.open(path @string_view)`, and is called as `File.open(path)`.
- `==` compares all fields, if all of them can be compared. Other operators need an interface, such as `struct Vector implements Add:` for `a + b`.
- Enums can carry data. `match` must cover every case, where `else:` stands for all remaining ones, and `if value is pattern:` looks for a single one.
- A case is written with a dot if its type is known, as in `Token(.newline, span)`. The full name always works.
- `?T` is a value that can be missing, with `none` and `if value is some(x):`.

## Modules

```arkoi
import front.scanner
from front.token import Token, TokenKind

pub fun scan(text @string_view) @List[Token]:
```

- Every file is a module, and its path is its name. `import front.scanner` makes it available as `scanner`.
- Modules can import each other, as all files are read before the names are resolved. Only constants can't depend on each other in a circle.
- Functions, types and fields are private to their module, unless they're marked with `pub`. A struct with a private field can only be created inside of its module.

## Failures

```arkoi
failure ParseFail:
    unexpected(line @u32, got @string)
    end_of_file

fun parse(text @string_view) @Program fails ParseFail:
    if text.is_empty():
        fail .end_of_file

program @auto = parse(text)!

program @auto = parse(text) handle failure:
    print("{failure}")
    return
```

- A failure is part of the signature and can carry data. `!` passes it on and has no other meaning.
- `handle failure:` reacts in the same way to every failure. `handle:` works like `match`, and must cover every case:

```arkoi
fun load(path @string_view) @Program fails FileFail, ParseFail:
    text @auto = File.open(path)!.read()!
    return parse(text)!

program @auto = load(path) handle:
    FileFail:
        print("can't read {path}")
        return
    ParseFail.unexpected(line, got):
        print("line {line}: {got} is unexpected")
        return
    ParseFail.end_of_file:
        print("the file is empty")
        return
```

- A function lists every kind of failure that it can have. A case is a single one, such as `ParseFail.end_of_file`, or a whole kind, such as `FileFail`. The dot alone is enough if there's only one kind.
- `load(path) ?? Settings()` replaces the value for every failure. Inside of a handler, `use Settings()` does the same.
- If there's no memory left, the program stops. This is no failure, as nearly every function would have it.

## Stopping the program

Mistakes that a program can't handle in a useful way stop it with a message and its place in the source, such as a wrong position in a list, a calculation that doesn't fit, or no memory. Cleanups don't run in this case, and the system frees the memory and closes the files.


## Ownership and references

Every value has one owner and is cleaned up automatically. Code without `unsafe` never has a dangling reference, because of three rules:

1. **Whatever contains a reference follows the rules of a reference.** It can't outlive what it points to.
2. **One writer or many readers.** The owner is locked until the last use of the reference.
3. **Nobody writes lifetimes.** A result that contains references belongs to `self` in a method, and to all reference parameters otherwise.

A type with an own cleanup implements an interface, and is never copied by itself:

```arkoi
pub struct File implements Cleanup:
    handle @s32

fun File.cleanup(self @mut):
    unsafe:
        close(self.handle)
```

- Values are cleaned up in the opposite order of their creation, however the function is left. The fields of a struct follow after the struct itself.
- A cleanup can't fail, as nobody could handle it.

The consequences of the three rules:

- A function that changes `self` and returns something with a reference locks `self` for as long as the result is used. Values that live long, such as tokens, store positions instead.
- Graphs and values that refer to each other use ids into a pool. This is the most inconvenient case, mainly for user interfaces and games.
- `Shared[T]` counts its owners and is read only, so circles can't be created.
- Global variables can't be changed outside of `unsafe`.
- The arguments of a call are evaluated before its `self` is locked.

The rules were tested with three parts of the compiler, see [borrowing](borrowing/README.md). Loosening them later breaks no programs, but tightening them would.

## Interfaces and generics

```arkoi
interface Comparable:
    fun less(self, other @Self) @bool

struct Version implements Comparable:
    major @u32

fun Version.less(self, other @Version) @bool:
    return self.major < other.major

fun largest[T @Comparable](items @List[T]) @ref T:
```

- Generics are compiled separately for each type. Interfaces say what `T` must be able to do, so mistakes are reported where the generic code is used.
- A type names its interfaces itself, thus a type of another module can't get a new one.

The name of an interface is also a type, which stands for any type that implements it:

```arkoi
passes @mut List[Box[Pass]] = []
passes.add(Box(SimplifyCFG()))

fun run_pass(pass @mut Pass, function @mut Function) @bool:
    return pass.run(mut function)
```

- The actual types have different sizes, so owning such a value needs a `Box`. Borrowing it doesn't.
- `a @Printable, b @Printable` can have different types, while `a @T, b @T` always have the same.
- An interface that uses `Self` in a parameter, such as `Comparable`, can only be used for generics, as nobody would know whether both types match.
- The method is looked up while the program runs, unless the compiler knows the type.

## Text

```arkoi
text @auto = "Käse"

text.bytes().length()            # 5
text.chars().length()            # 4
text.bytes()[1]                  # a u8, only half of the "ä"
text.chars()[1]                  # 'ä'
text.bytes()[0..3]               # "Kä", counted in bytes
text.chars()[0..2]               # "Kä", counted in characters
text.bytes().get(0..2)           # none, as it would cut the "ä" in half

for letter in text.chars():
    print("{letter}")
```

- `string` owns its text and can grow. `string_view` points to text that belongs to someone else, and is the type of a normal text literal. Both are always valid UTF-8.
- A `string` is passed as a `string_view` by itself, so parameters normally use `string_view`.
- A text has two views, which copy nothing: `bytes()` with `u8` and `chars()` with `char`. The text itself has no index and no length, as it wouldn't be clear which of them is meant.
- `char` is a whole character, such as `'ä'`. `b'a'` is a single byte.
- `chars()` has to read the text from the start to find a position or the length. This is allowed, but a review finds it if the index changes in a loop. `to_list()` creates a list with fast access.
- A part of a text is a text again, and the view only decides how it's counted. `[...]` stops the program if there is no such part, and `get(...)` gives `none`. Positions from `find` are counted in bytes.
- `"{name} has {count} errors"` puts values into a text and creates a new `string`. `{{` and `}}` are normal braces.
- `print` writes the parts of such a text directly, without creating it first.

An own type has two forms inside of a text:

```arkoi
struct Version implements Show:
    major @u32
    minor @u32

fun Version.show(self, output @mut Output):
    output.write("{self.major}.{self.minor}")

print("{version}")               # 0.1
print("{version:?}")             # Version(major = 0, minor = 1)
```

- `{version}` is for users and needs `Show`. The method writes to an output, so the parts of a large value don't create their own texts.
- `{version:?}` is for finding mistakes and works for every type, including its private fields. A type can replace it with the interface `Debug`, for example to hide a password.
- Both work the same in every build. A review lists each `:?`, so none is forgotten before a release.

## Messages of the compiler

| Kind | Meaning | Shown |
|---|---|---|
| Error | The program is wrong | Always |
| Warning | The program works, but it's probably a mistake, such as a variable that's never used | Always |
| Review | The program is right, but could be better, such as slow access in a loop or a forgotten `:?` | With `--review` |

## C and the runtime

```arkoi
extern fun[c] puts(text @*u8) @s32

pub fun[c] add(a @s32, b @s32) @s32:
    return a + b
```

- The calling convention is part of the function, and `extern` marks a function that's defined elsewhere.
- Programs are linked with libc, but normal programs only use Arkoi's own library.
- As soon as ownership exists, code that the compiler can't check needs an `unsafe:` block, such as calling a C function or using a pointer. Its author has checked it. An `unsafe fun` passes this responsibility on to its caller.
- A text literal ends with a zero byte, so it can be passed to C. Other texts can be a part of a longer one, and must be copied for that.

## Main

```arkoi
fun main():                      # exits with 0
fun main() @s32:               # exits with the result
fun main() fails FileFail:       # a failure is printed and exits with 1
```

## A complete program

```arkoi
import system
from files import File, FileFail

struct Counts:
    lines @usize = 0
    words @usize = 0

fun Counts.add(self @mut, line @string_view):
    self.lines += 1
    self.words += line.split(" ").count()

fun count(path @string_view) @Counts fails FileFail:
    text @auto = File.open(path)!.read()!

    counts @mut auto = Counts()
    for line in text.lines():
        counts.add(line)

    return counts

fun main():
    for path in system.arguments():
        counts @auto = count(path) handle failure:
            print("{path}: {failure}")
            continue

        print("{path}: {counts.lines} lines and {counts.words} words")
```

## Still open

- How a function without a name is written if it needs several lines inside of a call
- How a function can name the owner of its result, in case rule 3 is too strict too often
- The tools: a formatter, tests, and how a project with several files is built

## The 1.0 draft

The branch `docs_rework` contains an earlier draft of a complete specification. It's a source of ideas, but no target, and it differs from the decisions above in several places.
