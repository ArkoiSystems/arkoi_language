# Stabilization Plan

Based on a review of `main` at 4bae971 on 2026-12-15. Tick off the steps as we go.

**Goal:** every valid program compiles to correct code at `-O0` and `-O1`, every invalid program gets a diagnostic, and CI notices when that stops being true.

## How we work

- All phases except C share the branch `compiler-stabilization` and its pull request, with one commit per step.
- After each step: stop, review, and only commit and continue when told to.
- Each bug fix brings a test that fails without it.
- A step is done when its "Done when" holds and the full test suite passes in Debug with sanitizers.
- Steps marked **(tried)** worked in a throwaway prototype. The real change still has to be written properly.

## Phase 1: Test safety net

The end-to-end test runs 8 programs at `-O0` only, so it misses almost everything below.

- [x] **1.1 Run every program at `-O0` and `-O1`**
  - One test per program and level, so that one failure doesn't hide the others.
  - Write `.s`, `.o` and `.out` to a temporary directory instead of next to the sources.
  - Files: `tests/arkoi_language/e2e/test_e2e.cpp`
  - Done when: all 8 existing programs pass at both levels (they already do on `main`).

## Phase 2: Calls and returns

- [x] **2.1 Evaluate all arguments before passing them (tried)**
  - Problem: `sub(50, 8)` returns 0 at `-O0`, and in `sub(50, one(7))` the inner call takes the outer call's arguments.
  - Fix: in `il::Generator::visit(ast::Call&)`, generate every argument expression first, then emit all `arg` instructions directly before the `call`.
  - Done when: tests pass for two and six arguments and nested calls at `-O0`. At `-O1` they also need 3.2, which is therefore done next. Swapped arguments are tested in 2.3.
- [x] **2.2 Move the return value into its register (tried)**
  - Problem: `return 7` returns 0 at `-O1`. A returned variable is also pinned to `rax`, even when it lives across another call.
  - Fix: implement `visit(il::Return&)` in the x86_64 generator and remove the return handling from the `PreColorer`.
  - Done when: tests pass for a returned constant, a returned parameter and a returned value that lives across a call.
- [x] **2.3 Keep parameters out of copy propagation (tried)**
  - Problem: at `-O1`, `id(2) + a` reads `a` from `edi` after the call has overwritten it. `sub(b, a)` has the same cause.
  - Fix: don't replace a copy with the parameter itself, as parameters are pinned to argument registers.
  - Done when: both cases pass at `-O1`.

## Phase 3: Control flow and `-O1`

- [x] **3.1 End every block with exactly one jump (tried)**
  - Problem: `return` inside `while` emits two jumps and loses the edge to the exit block. A block that ends in `if` or `while` aborts Debug builds. Some blocks rely on falling through to the next one.
  - Fix: one helper in the IL generator that connects the current block to a target, and does nothing if the block already ended.
  - Done when: tests pass for a return in a loop, a loop inside `if` and `else`, and code after a fully returning `if`/`else`.
- [x] **3.2 Repair `SimplifyCFG` (tried)**
  - Problem: `fac(5)` and `fib(10)` are wrong at `-O1`.
  - Fix:
    - Update the phi labels when blocks are merged or removed.
    - Move `function.remove` out of the `assert`, which Release builds drop.
    - Replace `erase(end())` with `pop_back()`.
    - Don't modify the predecessors while iterating over them.
    - Never remove the entry block.
  - Done when: recursion and loops pass at `-O1` in Debug and Release.
- [x] **3.3 Fix the signedness in constant folding (tried)**
  - Problem: the `signed : unsigned` ternary turns a folded `s32` of -1 into 4294967295.
  - Done when: a negative `s16` widened to `s32` and then `s64` stays negative at `-O1`.
- [x] **3.4 Convert `u32` to `s64`**
  - Problem: the backend emits `movzx rax, eax`, which doesn't exist on x86-64, so the program doesn't assemble at either level. All other pairs of integer types work.
  - Fix: use a 32-bit `mov`, which already clears the upper 32 bits.
  - Done when: 1 and 4294967295 as `u32` keep their value as `s64` at both levels.
- [x] **3.5 Add an IL verifier**
  - Checks: every block ends in one terminator, the edges match the jump targets, and the phi labels match the predecessors.
  - Run it after IL generation and after each pass, in Debug builds and tests.
  - Done when: it passes for all test programs and rejects hand-built broken functions.

## Phase M: Uniform messages

Comes before phase 4, as 4.4, 6.3 and 6.8 build on it. Every message is a `pretty_diagnostics` report and goes through one `DiagnosticSink`. The exceptions are `--help` and `--version`, which stay plain text on `stdout`.

- [x] **M.1 Make `pretty_diagnostics` fit for every kind of message**
  - Add a severity for compiler bugs, and make the names and colors of the severities configurable.
  - Print a report that only has a message on a single line, without the closing `╯`.
  - Add the maximum width to `Config`, and allow to turn the line wrapping off, so that printed commands can be copied.
  - Don't count the color codes when indenting wrapped lines.
  - Done when: each change has a test there, and the pinned commit in our CI is updated.
- [x] **M.2 Use reports for all messages of the driver**
  - Add `ReportError` as the base class of every thrown error, and `InternalError` for compiler bugs.
  - The `DiagnosticSink` writes every report immediately, so errors are also visible if the compiler crashes afterwards. A filter hides the progress without `--verbose`.
  - Error codes: `E0xxx` for files and tools, `E1xxx` for the scanner, `E2xxx` for the parser and `E3xxx` for names and types.
  - Exit codes: 1 for every error, including compiler bugs. `--run` still returns the exit code of the program.
  - Done when: a missing file, a missing `as` or `ld`, and a compiler bug each print a report instead of crashing.
- [x] **M.3 Describe every message as an annotated struct**
  - Add annotations to `pretty_diagnostics`, so a struct with `[[=error("E1002", "Unexpected {got}")]]` describes a report.
  - Collect all messages in `utils/reports.hpp`, and throw them as `utils::Error`, which replaces the error classes of each stage.
  - Done when: no code of the compiler uses `Report::Builder`, the messages are unchanged, and the pinned commit in our CI is updated.

## Phase 4: Command line

Independent of phases 2 and 3, so it can be moved forward.

- [x] **4.1 Make the default mode and `--run` work without `--emit-asm`**
  - Use temporary `.s` and `.o` files unless the user asked to keep them.
- [x] **4.2 Make `-c` and `-a` write the files that the help text promises**
- [x] **4.3 Make the linked program executable**
  - Let `as` and `ld` write directly to the output path. Copying their temporary file into a stream is what loses the permission.
- [x] **4.4 Report a missing or unwritable file as an error instead of crashing**
  - Also fix the "Optimiozation" typo in the help text.
  - Done when (4.1 to 4.4): every command in `mkdocs/docs/getting-started/cli.md` works as written and has a test.

## Phase 5: Registers and stack

- [x] **5.1 Spill single variables (tried)**
  - Problem: one spill clears all register assignments. A function with parameters then crashes the compiler.
  - Fix: keep the other assignments and give only the spilled variables a stack slot. The generator already reads operands from memory, so `_rewrite` and its loop can go.
  - Done when: a function with one parameter and 9 live variables passes.
- [x] **5.2 Keep floats on the stack across calls (tried)**
  - Problem: every XMM register may be overwritten by a call, but floats stay in them.
- [x] **5.3 Describe the calling convention in one place**
  - Problem: the registers are global constants, and three places work out which argument goes into which register.
  - Fix: a `CallingConvention` contains the registers, and `ArgumentRegisters` determines the ones of the arguments. For now there's only the one of C.
  - Done when: the assembly of all test programs is identical to the one before, except that mixed arguments are moved in their written order.
- [x] **5.4 Support parameters that don't fit into registers**
  - Applies from the 7th integer and the 9th float parameter.
  - Problem: these arguments get an ordinary register, the callee never reads them from the stack, and `push` can't encode 32-bit or XMM operands.
  - Fix:
    - `ArgumentRegisters` becomes `ArgumentPlaces`, where `next()` returns a register or a stack offset. It also counts the bytes that the arguments need on the stack.
    - The caller writes 8-byte slots, and the callee reads them relative to `rbp`. Such functions therefore need a stack frame.
  - Done when: tests pass for 7 and 8 integers, 9 floats and a mix of both.
- [x] **5.5 Align the stack at every call**
  - Problem: an odd number of saved registers or stack arguments leaves the stack misaligned. C requires a multiple of 16 bytes, so a C function can crash.
  - Fix: the alignment and the size of the red zone become part of the `CallingConvention`, instead of being fixed in the `Resolver`.
  - Done when: the stack is aligned at every call, for even and odd numbers of saved registers and stack arguments. As Arkoi can't call C yet, the test adds a check before every `call` in the generated assembly.
- [x] **5.6 Generate the same assembly every time**
  - Problem: the same source can give different assembly, for example when only the output path is longer. The cause is looping over hash containers with pointers as keys, whose order depends on the memory addresses.
  - Fix: loop in the order of the blocks when the variables are renamed, and keep the predecessors of a block in an `OrderedSet`.
  - Done when: the assembly, IL and CFG of all test programs are identical for different output paths and settings of `malloc`.

## Phase 6: Correct language behavior

- [x] **6.1 NaN comparisons**: `==`, `<` and `<=` must be false and `!=` true when an operand is NaN.
- [x] **6.2 Parser crashes**: empty file, function without a body, and a lone `a` as a statement.
- [x] **6.3 Type errors as diagnostics**: replace the `std::runtime_error` throws for user mistakes in `type_resolver.cpp` (e.g. a wrong argument count).
- [x] **6.4 Missing `return`**: report a function whose end can be reached, as every path must return a value.
  - The end of a function is marked as `Unreachable` in the IL. `ConstantPropagation` and `SimplifyCFG` run at every optimization level and remove the ones that are never reached, and the `ReturnChecker` reports the rest.
  - These passes decide which programs are valid. They can accept more later (e.g. `while 1 == 1`), but never less.
- [x] **6.5 Use of a variable in its own declaration**: reject `a @s32 = a`. If an outer scope has a variable with the same name, its value is used.
- [x] **6.6 Missing `main`**: report it before the linker does.
- [x] **6.7 Function names such as `rax` or `_start`**: all functions except `main` get the prefix `arkoi_` in the assembly, so that every name stays allowed.
- [ ] **6.8 Diagnostic tests**: programs that must fail, each with its expected error code.
- [ ] **6.9 Handle UTF-8 safely in the scanner (tried)**
  - Problem: the scanner reads single bytes, so `ä` is reported twice and `€` three times, and only as a "non-ASCII character".
  - Fix:
    - Read the whole character with `pretty_diagnostics::utf8_size`, which returns 0 for an invalid one.
    - Show it with `std::format("{:?}", ...)`, which escapes invalid bytes. This replaces `describe_char`, but uses double quotes.
    - Skip the whole character after an error, instead of one byte.
  - A label for the whole character is drawn too wide (`╰┴─▶` for `ä`), so `pretty_diagnostics` must be fixed before the span can cover all bytes.
  - Done when: `ä`, `€` and an invalid byte each give a single error, and the message is always valid UTF-8.
- [x] **6.10 Signature of `main`**: report parameters, as nobody passes a value for them, and a return type that is not an integer, as it becomes the exit code.

## Phase 7: Packaging, docs and cleanup

- [ ] **7.1 Installed library**: keep the folder structure, install `numeric_literal.hpp`, the `.tpp` files and the header of `pretty_diagnostics`, without overwriting an installed version of it. Add a small consumer project to CI.
- [ ] **7.2 README and install guide**: CMake 4.2, the real binary path, `-O0`/`-O1`, and `tests/` instead of `test/`.
- [ ] **7.3 Language docs**: numeric literals, type suffixes and unary operators.
- [ ] **7.4 Cleanup**: remove the commented-out code in `type_resolver.cpp` and `get_base_path` (unused since 1.1), and regenerate the files in `example/`.
- [ ] **7.5 Roadmap**: add planned features, so that it shows more than finished work.
- [ ] **7.6 Pull requests**: merge #12, rerun CI for #11 and then merge it. For #10, see decision C.

## Phase C: Calling conventions

A new feature, so it starts after the stabilization is merged and gets its own branch. It can stop after C.2, where `arkoi` and `c` are both complete.

- [ ] **C.1 Select the calling convention per function**
  - Syntax: for example `fun[c] add(a @s32, b @s32) @s32:`. An unknown name is an error.
  - `arkoi` is the default. It starts with the rules of `c`, but is documented as unstable, so that it can be optimized later. `main` always uses `c`.
  - Functions with `c` don't get the prefix `arkoi_` (6.7), as C couldn't find them otherwise.
  - `il::Function` and `il::Call` both store the convention, as the caller has to follow the one of the called function.
  - Done when: a C program can call a `c` function.
- [ ] **C.2 Declare external functions and link with libc**
  - Problem: every function needs a body, and the linked program has its own `_start` without libc.
  - The assembly must also contain `.section .note.GNU-stack,"",@progbits`. Without it, GCC prints a warning and makes the stack of the program executable.
  - Done when: an Arkoi program calls `abs` and `sqrt`, and its stack isn't executable.
- [ ] **C.3 Preserve registers per call**
  - A variable that is needed after several calls must get a register that all of them preserve. This includes floats.
  - A function must also save the registers that it has to preserve, but that a called function can overwrite.
  - Done when: random programs that mix conventions with different preserved registers give correct results.
- [ ] **C.4 Let the allocator provide the temporary registers**
  - Problem: the generator always uses `r10`, `r11`, `xmm10` and `xmm11`, so no convention can use or preserve them.
  - Arguments that have to swap their registers also need a temporary place.
  - Done when: no register is reserved for the generator.
- [ ] **C.5 Support the calling convention of Windows**
  - Differs from `c` in nearly every rule, so it shows whether the design is general. It also works on Linux, where GCC offers it as `ms_abi`.
  - Needs C.4, as functions must preserve `xmm10` and `xmm11`.
  - The caller also has to reserve 32 bytes on the stack for every call, which the `CallingConvention` can't describe yet.
  - Done when: calls in both directions work with `ms_abi` functions of GCC.
- [ ] **C.6 Give `arkoi` its own rules**
  - Done when: the test programs are measurably faster than with the rules of `c`.

## Open decisions

| | Question | Needed before | Recommendation |
|---|---|---|---|
| C | How do we continue with the docs rework (#10)? | 7.6 | New branch from `main` with only the `mkdocs/` changes, as the numeric work is already merged |

## Later

Not part of this plan: a real `@char` type, folding of arithmetic (only casts are folded today), and relaxing the strict rule for literals next to a typed operand.
