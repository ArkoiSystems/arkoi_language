# Factorial

Prints the factorials from 1 to 12, where the factorial of n is the product of all numbers from 1 to n.

## How it works

Arkoi has no standard library yet, so it prints with `putchar` from libc, which it declares with `extern`. Every program is linked with libc, so the declaration is all it needs:

```arkoi
extern fun[c] putchar(c @s32) @s32
```

It computes every factorial twice: `factorial_recursive` multiplies n with the factorial of n - 1, and `factorial_while` multiplies in a loop. If both don't agree, the program returns 1 as its exit code. It stops at 12, as 13! doesn't fit into `@u32`. Numbers are printed by `print_number`, which calls itself with the number divided by 10 before it prints the last digit, so the digits come out from left to right.

## Running it

Compile and run it in one step, or with the optimizations turned on:

```bash
arkoi example/factorial/factorial.ark --run
arkoi example/factorial/factorial.ark -O1 --run
```

Build a program to run it later:

```bash
arkoi example/factorial/factorial.ark --output factorial
./factorial
```

Compare the output with `factorial.out`, which holds exactly what the program prints. The tests do the same at `-O0` and `-O1`:

```bash
arkoi example/factorial/factorial.ark --run | diff - example/factorial/factorial.out
```

Look at what the compiler generates. This writes the assembly (`.s`), the intermediate language (`.il`) and the control flow graph (`.dot`) next to the program, which git ignores:

```bash
arkoi example/factorial/factorial.ark --compile-only --emit-il --emit-cfg
```

## Limitations

- **No `%`:** the remainder is computed by `remainder(a, b)`, as `a - a / b * b`.
- **No shared code between files:** files can't call each other's functions yet, so the example defines `print_number` and `remainder` itself, just like the other examples.
- **Every function returns a value:** `print_number` returns the result of its last `putchar`, which the callers ignore.
