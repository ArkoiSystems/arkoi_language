# Implementation Roadmap

Last updated: 2026-12-21

---

Checklist convention:
- Implemented/present: [x]
- Planned: [ ]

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
- [ ] Imports
  - Summary: Makes the functions of another file visible, so that several files can share code
  - First version: `import other` loads `other.ark` from the same folder, without packages or renaming
- [ ] Pointers
  - Summary: Types for memory addresses, which most functions of C need
- [ ] Functions without a result
  - Summary: A return type like `void` in C, as every function has to return a value today
- [ ] Structs
  - Summary: Types with several fields, which can also be passed to functions and returned
- [ ] Several results
  - Summary: Functions that return more than one value
- [ ] Endless loops
  - Summary: Adds `loop` with `break` and `continue`, so an endless loop doesn't need `while true`
- [ ] Explicit conversions
  - Summary: Converts any value to another type, where `x@u8` is a syntax error today
- [ ] Literals next to a variable
  - Summary: Relaxes the rule that a literal always gets the type of the other operand, so `a * 1.5` is an error today if `a` is a `@s32`
- [ ] More operators
  - Summary: Adds `%`, `!` and the bit operations
- [ ] Character type
  - Summary: A real `@char`, as a character is only a `@u8` today
- [ ] Arrays and strings
  - Summary: Types for several values in a row
  - Needs: Pointers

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
- [ ] Folding of arithmetic
  - Summary: Calculates operations like `2 * 3` at compile time, as only conversions are calculated today
- [ ] Inlining
  - Summary: Replaces calls of small functions with their code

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
- [ ] Variadic functions
  - Summary: Calls C functions with any number of arguments, such as `printf`
  - Needs: External functions
- [ ] System calls
  - Summary: Calls the kernel directly, which has its own calling convention and uses `syscall` instead of `call`

### Calling conventions

Each function selects how it's called, so that code can be shared with C. The entries build on each other in this order, and `arkoi` and `c` are both complete after the second one.

- [x] Calling convention per function
  - Summary: Selects the convention with a syntax like `fun[c] add(a @s32, b @s32) @s32:`, where an unknown name is an error
  - Default: `arkoi`, which starts with the rules of `c`, but is documented as unstable so that it can be optimized later. `main` always uses `c`
  - Names: functions with `c` don't get the prefix `arkoi_` in the assembly, as C couldn't find them otherwise
  - Reserved: a function with `c` can't be called `_start` or start with `arkoi_` (E3010), and the labels of blocks and constants are local (`.L`), so they can't collide with it
  - Design: `il::Function` and `il::Call` both store the convention, as the caller has to follow the one of the called function
  - Linking: constants are addressed relative to `rip` and the stack isn't executable (`.note.GNU-stack`), so an object file also works in a C program that GCC builds
  - Done when: a C program can call a `c` function, which `CommandLine.LinksWithAProgramInC` tests with `cc`
- [ ] External functions
  - Summary: Declares functions without a body and links with libc, as the linked program has its own `_start` without libc today
  - Done when: an Arkoi program calls `abs` and `sqrt`
- [ ] Preserved registers per call
  - Summary: Gives a variable that is needed after several calls a register that all of them preserve, which includes floats
  - Design: a function must also save the registers that it has to preserve, but that a called function can overwrite
  - Done when: random programs that mix conventions with different preserved registers give correct results
- [ ] Temporary registers from the allocator
  - Summary: Frees `r10`, `r11`, `xmm10` and `xmm11`, which the generator always uses, so no convention can use or preserve them
  - Design: arguments that have to swap their registers also need a temporary place
  - Done when: no register is reserved for the generator
- [ ] Calling convention of Windows
  - Summary: Differs from `c` in nearly every rule, so it shows whether the design is general. It also works on Linux, where GCC offers it as `ms_abi`
  - Design: functions must preserve `xmm10` and `xmm11`, and the caller has to reserve 32 bytes on the stack for every call, which the `CallingConvention` can't describe yet
  - Done when: calls in both directions work with `ms_abi` functions of GCC
- [ ] Own rules for `arkoi`
  - Summary: Optimizes the default convention for Arkoi programs
  - Done when: the test programs are measurably faster than with the rules of `c`

## 5. Diagnostics
- [x] Error messages
  - Summary: Shows mistakes with their place in the source, and continues to find further ones
  - Files: include/utils/diagnostics.hpp, include/utils/reports.hpp, src/utils/diagnostics.cpp
- [x] JSON output
  - Summary: Prints every message as a JSON object with `--json`, so that other programs can read it
  - Files: src/main.cpp
- [ ] Warnings for conversions
  - Summary: Warns if a conversion can lose a part of the value
- [ ] Whole UTF-8 characters
  - Summary: Reports a character like `ä` once and marks all of it
  - Steps: see step 5 in PLAN.md

## 6. Testing
- [x] GoogleTest integration
  - Summary: Third-party test framework wired into the build
  - Target: arkoi_language_tests
- [x] Snapshot tests for scanner
  - Summary: Ensures tokenization output remains stable
  - Files: tests/snapshot/scanner/*
- [x] Snapshot tests for parser
  - Summary: Ensures parsed output remains stable
  - Files: tests/snapshot/parser/*
- [x] End-to-end tests
  - Summary: Compiles and executes a program and validates output
  - Files: tests/e2e/*
- [x] Unit tests
  - Summary: Validates CFG utilities and interference graph behavior
  - Files: tests/il/test_cfg.cpp, tests/utils/test_interference.cpp
