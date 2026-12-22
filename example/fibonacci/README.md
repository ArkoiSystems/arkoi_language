# Fibonacci

Prints the first 20 Fibonacci numbers, where each one is the sum of the two before it.

## How it works

Arkoi has no standard library yet, so it prints with `putchar` from libc, which it declares with `extern`. Every program is linked with libc, so the declaration is all it needs:

```arkoi
extern fun[c] putchar(c @s32) @s32
```

`fib` computes a number recursively: the first two are 0 and 1, and every other one is `fib(n - 1) + fib(n - 2)`. As every call makes two more, this is slow for large numbers, but fine for the first 20. Numbers are printed by `print_number`, which calls itself with the number divided by 10 before it prints the last digit, so the digits come out from left to right.

## Running it

Compile and run it in one step, or with the optimizations turned on:

```bash
arkoi example/fibonacci/fibonacci.ark --run
arkoi example/fibonacci/fibonacci.ark -O1 --run
```

Build a program to run it later:

```bash
arkoi example/fibonacci/fibonacci.ark --output fibonacci
./fibonacci
```

Compare the output with `fibonacci.out`, which holds exactly what the program prints. The tests do the same at `-O0` and `-O1`:

```bash
arkoi example/fibonacci/fibonacci.ark --run | diff - example/fibonacci/fibonacci.out
```

Look at what the compiler generates. This writes the assembly (`.s`), the intermediate language (`.il`) and the control flow graph (`.dot`) next to the program, which git ignores:

```bash
arkoi example/fibonacci/fibonacci.ark --compile-only --emit-il --emit-cfg
```

## Limitations

- **No `%`:** the remainder is computed by `remainder(a, b)`, as `a - a / b * b`.
- **No shared code between files:** files can't call each other's functions yet, so the example defines `print_number` and `remainder` itself, just like the other examples.
- **Every function returns a value:** `print_number` returns the result of its last `putchar`, which the callers ignore.
