# Implementation Roadmap

Last updated: 2026-12-30

The decisions behind the planned features are in [DESIGN.md](design/DESIGN.md), and bug fixes are in [PLAN.md](PLAN.md).

---

Checklist convention:
- Implemented/present: [x]
- Planned: [ ]

# Planned

The steps build on each other. The entries of a step are independent wherever possible, and each one is finished with its tests and its docs, so work can stop after any of them.

## Step 1: C functions

**Goal:** Hello world.

- [x] Calling convention per function
  - Summary: Selects the convention with `fun[c] add(a @s32, b @s32) @s32:`, where an unknown name is an error
  - Default: `arkoi`, which starts with the rules of `c`, but is documented as unstable so that it can be optimized later. `main` always uses `c`
  - Names: functions with `c` don't get the prefix `arkoi_` in the assembly, as C couldn't find them otherwise
  - Reserved: a function with `c` can't be called `_start` or start with `arkoi_` (E3010), and the labels of blocks and constants are local (`.L`), so they can't collide with it
  - Design: `il::Function` and `il::Call` both store the convention, as the caller has to follow the one of the called function
  - Linking: constants are addressed relative to `rip` and the stack isn't executable (`.note.GNU-stack`), so an object file also works in a C program that GCC builds
  - Done when: a C program can call a `c` function, which `CInterop.LinksWithAProgramInC` tests with `cc`
- [x] External functions
  - Summary: Declares functions without a body with `extern fun[c]`, where the convention is required, and links with libc through `cc`, whose start code calls `main`
  - Libraries: `-l NAME` links another library, such as `-lm` for `sqrt`
  - Errors: a missing convention and a block after `extern` are E2001, and `extern main` is E3011
  - Done when: an Arkoi program calls `putchar`, `abs` and `sqrt`, which `CInterop.CallsFunctionsOfC` tests
- [x] Text for C functions
  - Summary: Adds the pointer type `*u8` and text literals, which end with a zero byte and can only be passed to C functions at first
  - Texts: can contain any UTF-8 and the escape sequences of characters, but no zero byte. They can be stored, passed and returned, but not used with operators or converted
  - Temporary: a text literal only has the type `*u8` until `ref string` exists, and the parser only accepts pointers to `u8` until unsafe code adds the others
  - Done when: `puts("Hello world")` works, which `CInterop.PassesTextsToC` and the example `hello_world` test

## Step 2: Final syntax of the basics

**Goal:** existing programs look the way they will stay. It comes early, as it breaks existing programs.

- [x] Words for operators
  - Summary: `and`, `or` and `not` replace `&&` and `||`
  - Precedence: like in Python, `not` binds weaker than a comparison and stronger than `and`, so `not a == b` is `not (a == b)`
- [x] Fixed variables
  - Summary: Variables can only be changed if they are declared with `mut`, as in `mut count @s32 = 0`, and parameters can't be changed
  - Syntax: modifiers such as `mut`, `const` and `own` stand in front of the name, and everything after the `@` is the type
- [x] Inferred types
  - Summary: `@auto` takes the type of the value. A whole number without an expected type is always an `@s32`, and one that doesn't fit needs a conversion such as `@s64(5000000000)`
- [ ] Constants
  - Summary: `const` for values that are known while compiling, also outside of functions
- [x] Safe conversions
  - Summary: Only conversions without loss happen by themselves. Others are written as `@u8(value)` and stop the program if the value doesn't fit, and a comparison of two types never gives a wrong answer
- [x] Literals next to a variable
  - Summary: A number with a point becomes an `f64` next to an integer, so `a * 1.5` works if `a` is a `@s32`
  - Needs: Safe conversions
- [x] Checked calculations
  - Summary: Stops the program if a result doesn't fit into its type, and adds `+%`, `-%` and `*%` that wrap around on purpose
- [ ] Functions without a result
  - Summary: The return type can be left out, also for `main`, which then exits with 0
- [ ] Endless loops
  - Summary: Adds `loop`, `break` and `continue`
- [ ] Named arguments
  - Summary: `open(path, create = true)`, and default values for parameters
- [ ] Strict conditions
  - Summary: Only a `bool` is a condition, and it's no number anymore, so `if count:` and `true + 1` are errors
- [ ] Value of a condition
  - Summary: `a if condition else b` chooses between two values
- [ ] More operators
  - Summary: Adds `%`, the bit operations and short assignments such as `+=`

## Step 3: Modules and own types

**Goal:** programs with several files and their own data.

- [ ] Modules
  - Summary: `import front.token` and `from front.token import Token`, where only `pub` declarations are visible, and modules can import each other
- [ ] Structs
  - Summary: Types with several fields, which can also be passed to functions and returned
- [ ] Methods
  - Summary: `fun Counts.add(mut self, ...)`, which is called with a dot
- [ ] Enums and `match`
  - Summary: Types with several cases that can carry data, `match` over all of them, and `if value is pattern:`
- [ ] Comparing own types
  - Summary: `==` compares all fields or the case of an enum
- [ ] Optional values
  - Summary: `?T` with `none`, and `??` for a replacement or for leaving early
- [ ] Several results
  - Summary: Tuples with names, such as `@(quotient @s32, rest @s32)`
- [ ] Arrays with a fixed size
  - Summary: `[4]u8` with a check of the index, and `for` loops over them and over ranges such as `0..10`

## Step 4: Ownership

**Goal:** the main idea of Arkoi works.

- [ ] Owners and cleanup
  - Summary: `move`, `copy` and `own`, and the interface `Cleanup` for the end of a value's life, which the compiler knows until interfaces exist
- [ ] References
  - Summary: `mut` parameters, `ref`, `Slice[T]` and `ref string`, with the three rules of the design
  - Design: a check on the IL that runs before the optimizations at every level, like the `ReturnChecker`
- [ ] Values on the heap
  - Summary: `Box[T]`, which is built into the compiler until generics exist
- [ ] Failures
  - Summary: `fails` with a `failure` that can carry data, `!` to pass it on, `handle` with cases like `match`, and `??` for a replacement
- [ ] Unsafe code
  - Summary: `unsafe` blocks and functions, for calling C and for reading and writing through pointers

## Step 5: Generics and library

**Goal:** the first release, followed by useful command line tools.

- [ ] Generics with interfaces
  - Summary: `List[T]`, where interfaces say what `T` must be able to do
- [ ] Operators for own types
  - Summary: Interfaces such as `Add` for `a + b` and `Comparable` for `a < b`
  - Needs: Generics with interfaces
- [ ] Interfaces as types
  - Summary: `List[Box[Pass]]` for different types with the same interface
  - Needs: Generics with interfaces
- [ ] Collections
  - Summary: `List`, `Map`, `Set` and `Pool`, with `for` loops over them
- [ ] Text
  - Summary: `string` that owns its text, `bytes()` and `chars()` with the type `Chars` to look at it, and values inside of a text such as `"{count} errors"`, with `Show` and `:?` for own types
- [ ] First release
  - Summary: A version for other people, with a README that describes Arkoi as a language and not as a toy compiler
  - Needs: Collections, Text
- [ ] Files and printing
  - Summary: An own library on top of libc, so that normal programs don't need C
- [ ] Functions without a name
  - Summary: `fun(token @Token) @usize: return token.span.start`, which can read the variables around it
- [ ] Shared values
  - Summary: `Shared[T]`, which counts its owners and is read only

## Step 6: Arkoi in Arkoi

**Goal:** the compiler compiles itself.

- [ ] One part at a time
  - Summary: Starts with the scanner, and compares the output with the one of the C++ version
- [ ] Other platforms
  - Summary: For example ARM64, once self-hosting works

## Independent of the steps

- [ ] Preserved registers per call
  - Summary: Gives a variable that is needed after several calls a register that all of them preserve, which includes floats
  - Design: a function must also save the registers that it has to preserve, but that a called function can overwrite
  - Needs: Calling convention per function
  - Done when: random programs that mix conventions with different preserved registers give correct results
- [ ] Temporary registers from the allocator
  - Summary: Frees `r10`, `r11`, `xmm10` and `xmm11`, which the generator always uses, so no convention can use or preserve them
  - Design: arguments that have to swap their registers also need a temporary place
  - Done when: no register is reserved for the generator
- [ ] Copies of parameters from the allocator
  - Summary: Moves a parameter out of its argument register in the allocator, so copy propagation no longer has to keep copies of parameters for it
  - Design: the pre-colorer binds a parameter to its argument register for its whole life, but a call overwrites that register and binds its own arguments to it. Splitting the live range of the parameter, or a copy that the allocator inserts, frees the register
  - Done when: `CopyPropagation` doesn't know about parameters, and functions that use a parameter after a call give correct results at -O1
- [ ] Coalescing of copies
  - Summary: Gives a phi and the values that are copied into it the same register where their lives don't overlap, so the copies disappear
  - Design: phi copies that end up in two registers write a move back right after a move, such as `mov eax, ecx` and `mov ecx, eax`, which the -O1 snapshots contain 68 times. Removing the second move afterwards doesn't always do the same, as a move of 32 bits also clears the upper half of the register
  - Done when: the -O1 snapshots contain no move back right after a move, and all programs give the same results as before
- [ ] Calling convention of Windows
  - Summary: Differs from `c` in nearly every rule, so it shows whether the design is general. It also works on Linux, where GCC offers it as `ms_abi`
  - Design: functions must preserve `xmm10` and `xmm11`, and the caller has to reserve 32 bytes on the stack for every call, which the `CallingConvention` can't describe yet
  - Needs: Preserved registers per call, Temporary registers from the allocator
  - Done when: calls in both directions work with `ms_abi` functions of GCC
- [ ] Own rules for `arkoi`
  - Summary: Optimizes the default convention for Arkoi programs
  - Done when: the test programs are measurably faster than with the rules of `c`
- [ ] Variadic functions
  - Summary: Calls C functions with any number of arguments, such as `printf`
  - Needs: External functions
- [ ] System calls
  - Summary: Calls the kernel directly, which has its own calling convention and uses `syscall` instead of `call`
- [x] Without libc
  - Summary: Links a program without libc with `--no-libc`, for which the compiler generates its own `_start` and passes `-nostdlib -static` to `cc`
  - Done when: a program without libc exits with the result of `main`, which `Program.ExitsSuccessfullyWithoutLibc` tests for every program
- [ ] Folding of arithmetic
  - Summary: Calculates operations like `2 * 3` at compile time, as only conversions are calculated today
  - Design: comparisons of two constants are folded too, so SimplifyCFG removes the checks that constants decide at -O1, such as both checks of `x / 10`. A calculation is folded together with its status, which then tells whether the constant result fits
- [x] Jumps to the next block
  - Summary: Leaves out the jump to the block that is written right after the current one, and removes blocks that only jump on, also behind an `if`. This removed 16% of the instructions in the -O1 snapshots
  - Design: SimplifyCFG lets an `if` branch past a block that only contains a `goto`, unless the target has phis, as their copies go in front of the jump and would run on both paths. The generator writes the blocks in the order of `Function::blocks()`, and jumps to the other block on the inverted condition if the block of a true condition follows. Every block keeps its label, so the assembly stays easy to match with the IL
  - Done when: the -O1 snapshots contain no jump to a jump, and no `jmp` to the label directly after it except the one of the last `stop` in front of the stop routine, and all programs give the same results as before
- [ ] Peephole optimization
  - Summary: Shortens instructions in the finished assembly at -O1, which the generator writes one IL instruction at a time
  - Design: `cmp reg, 0` can become `test reg, reg`, which sets the same flags, 115 times in the -O1 snapshots, and `mov reg, 0` can become `xor`, 206 times. As `xor` changes the flags, it only works where nothing reads them before they're set again. The generator could choose both itself, as only the phi copies between a comparison or status and its jump need the flags, while a pass over `Assembly::text` has to know which instructions read or write them. Later patterns across IL instructions need such a pass anyway
  - Done when: the -O1 snapshots contain no `cmp` of a register with 0, and a `mov` of 0 only where the flags are read after it, and all programs give the same results as before
- [ ] Inlining
  - Summary: Replaces calls of small functions with their code
- [ ] Whole UTF-8 characters
  - Summary: Reports a character like `ä` once and marks all of it
  - Steps: see step 5 in PLAN.md
- [ ] Character type
  - Summary: A real `@char` for whole characters such as `'ä'`, as a character is only a `@u8` today. A byte is written as `b'a'`
- [ ] Warnings
  - Summary: Reports correct programs that probably contain a mistake, such as a variable that's never used, or a result that's ignored although the function changes nothing
- [ ] Reviews
  - Summary: Reports with `--review` what could be better, such as `text.chars()[i]` in a loop, which reads the text from the start in every round, or a forgotten `:?`

# Implemented

## 1. Language Frontend
- [x] Scanner (Lexer)
  - Summary: Converts source text into a stream of tokens with locations
  - Files: include/front/scanner.hpp, src/front/scanner.cpp
- [x] Parser 
  - Summary: Builds the AST from tokens with basic error recovery
  - Files: include/front/parser.hpp, src/front/parser.cpp
- [x] Tokens
  - Summary: Token specification and helpers used by the lexer/parser
  - Files: include/front/token.hpp, src/front/token.cpp
- [x] AST nodes and visitor
  - Summary: Node types and visitor utilities for traversals
  - Files: include/ast/*
- [x] Symbol table
  - Summary: Scoped symbol storage and lookup for declarations/uses
  - Files: include/sem/symbol_table.hpp, include/sem/symbol_table.tpp
- [x] Name resolver
  - Summary: Binds identifiers to declarations across scopes
  - Files: include/sem/name_resolver.hpp, src/sem/name_resolver.cpp, include/sem/name_resolver.tpp
- [x] Type resolver
  - Summary: Computes expression and declaration types
  - Files: include/sem/type_resolver.hpp, src/sem/type_resolver.cpp
- [x] Numeric literals
  - Summary: Parses numbers in four bases and checks whether their type can represent them
  - Files: include/sem/numeric_literal.hpp, src/sem/numeric_literal.cpp

## 2. Intermediate Representation
- [x] IR generator from AST
  - Summary: Lowers AST into IL modules, functions, blocks, and instructions
  - Files: include/il/generator.hpp, src/il/generator.cpp
- [x] Core IR structures
  - Summary: Core data model for the IL like modules, functions, basic blocks, and instructions
  - Files: see include/il/* and src/il/*
- [x] Control Flow Graph (CFG)
  - Summary: Build/traverse CFGs and query edges
  - Files: include/il/cfg.hpp, src/il/cfg.cpp, include/il/cfg.tpp
- [x] Dataflow framework
  - Summary: Generic forward/backward analyses with lattices/transfer
  - Files: include/il/dataflow.hpp, include/il/dataflow.tpp
- [x] Liveness analyses
  - Summary: Computes live-in/live-out for values and registers
  - Files: include/il/analyses.hpp, src/il/analyses.cpp
- [x] SSA form
  - Summary: Gives every variable a single definition, and replaces the phi instructions again before generating code
  - Files: include/il/ssa.hpp, src/il/ssa.cpp
- [x] IL verifier
  - Summary: Finds invalid IL after the generator and after every pass, which is only enabled for debug builds
  - Files: include/il/verifier.hpp, src/il/verifier.cpp
- [x] IL as text
  - Summary: Formatters for modules, functions, blocks and instructions, which write the IL for inspection and debugging
  - Files: include/il/cfg.hpp, src/il/cfg.cpp, include/il/instruction.hpp, src/il/instruction.cpp
- [x] CFG view
  - Summary: Graphviz DOT view of the CFG, with the live operands of each block
  - Files: include/il/cfg_view.hpp, src/il/cfg_view.cpp

## 3. Optimizations
- [x] Pass manager
  - Summary: Manages a sequence of optimization passes and their dependencies
  - Files: include/opt/pass.hpp, src/opt/pass.cpp
- [x] Constant Folding
  - Summary: Calculates conversions of constants at compile time
  - Files: include/opt/constant_folding.hpp, src/opt/constant_folding.cpp
- [x] Constant Propagation
  - Summary: Replaces variables with their constant value
  - Files: include/opt/constant_propagation.hpp, src/opt/constant_propagation.cpp
- [x] Copy Propagation
  - Summary: Replaces copies of a variable with the variable itself
  - Files: include/opt/copy_propagation.hpp, src/opt/copy_propagation.cpp
- [x] Dead Code Elimination
  - Summary: Removes instructions with no observable side effects
  - Files: include/opt/dead_code_elimination.hpp, src/opt/dead_code_elimination.cpp
- [x] Simplify CFG
  - Summary: Merges trivial blocks and removes unreachable edges
  - Files: include/opt/simplify_cfg.hpp, src/opt/simplify_cfg.cpp
- [x] Return check
  - Summary: Reports functions that don't return a value on every path
  - Files: include/opt/return_checker.hpp, src/opt/return_checker.cpp

## 4. Code Generation (x86_64)
- [x] Instruction selection / code generation
  - Summary: Lowers IL to GNU Intel x86_64 assembly
  - Files: include/x86_64/generator.hpp, src/x86_64/generator.cpp
- [x] Operand/register modeling
  - Summary: Abstractions for registers, immediates, and memory
  - Files: include/x86_64/operand.hpp, src/x86_64/operand.cpp
- [x] Register allocation
  - Summary: Assigns virtual registers to physical and handles spills
  - Files: include/x86_64/allocator.hpp, src/x86_64/allocator.cpp
- [x] Simple DWARF generation (only stepping)
  - Summary: Generates DWARF debug information for the generated assembly
  - Files: include/x86_64/generator.hpp, src/x86_64/generator.cpp
- [x] Interference graph utility
  - Summary: Builds and queries interference for allocation decisions
  - Files: include/utils/interference_graph.hpp, include/utils/interference_graph.tpp
- [x] Mapping helpers
  - Summary: Helpers for calling conventions and operand mappings
  - Files: include/x86_64/resolver.hpp, src/x86_64/resolver.cpp

## 5. Diagnostics
- [x] Error messages
  - Summary: Shows mistakes with their place in the source, and continues to find further ones
  - Files: include/utils/diagnostics.hpp, include/utils/reports.hpp, src/utils/diagnostics.cpp
- [x] JSON output
  - Summary: Prints every message as a JSON object with `--json`, so that other programs can read it
  - Files: src/main.cpp

## 6. Testing
- [x] GoogleTest integration
  - Summary: Third-party test framework wired into the build
  - Target: arkoi_language_tests
- [x] Snapshot tests for scanner
  - Summary: Ensures tokenization output remains stable
  - Files: tests/arkoi_language/front/snapshots/scanner/*
- [x] Snapshot tests for parser
  - Summary: Ensures parsed output remains stable
  - Files: tests/arkoi_language/front/snapshots/parser/*
- [x] End-to-end tests
  - Summary: Compiles and executes a program and validates output
  - Files: tests/arkoi_language/e2e/*
- [x] Unit tests
  - Summary: Validates CFG utilities and interference graph behavior
  - Files: tests/arkoi_language/il/test_cfg.cpp, tests/arkoi_language/utils/test_interference_graph.cpp
