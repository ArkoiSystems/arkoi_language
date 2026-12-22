# Primes

Prints all prime numbers below 100, ten per line.

## How it works

Arkoi has no standard library yet, so it prints with `putchar` from libc, which it declares with `extern`. Every program is linked with libc, so the declaration is all it needs:

```arkoi
extern fun[c] putchar(c @s32) @s32
```

`is_prime` tries every divisor from 2 up to the square root of the number, and returns `false` from inside the loop as soon as one divides it. A larger divisor isn't needed, as it would come with a smaller one that was already tried. Numbers are printed by `print_number`, which calls itself with the number divided by 10 before it prints the last digit, so the digits come out from left to right.

## Running it

Compile and run it in one step, or with the optimizations turned on:

```bash
arkoi example/primes/primes.ark --run
arkoi example/primes/primes.ark -O1 --run
```

Build a program to run it later:

```bash
arkoi example/primes/primes.ark --output primes
./primes
```

Compare the output with `primes.out`, which holds exactly what the program prints. The tests do the same at `-O0` and `-O1`:

```bash
arkoi example/primes/primes.ark --run | diff - example/primes/primes.out
```

Look at what the compiler generates. This writes the assembly (`.s`), the intermediate language (`.il`) and the control flow graph (`.dot`) next to the program, which git ignores:

```bash
arkoi example/primes/primes.ark --compile-only --emit-il --emit-cfg
```

## Limitations

- **No `%`:** the remainder is computed by `remainder(a, b)`, as `a - a / b * b`.
- **No shared code between files:** files can't call each other's functions yet, so the example defines `print_number` and `remainder` itself, just like the other examples.
- **Every function returns a value:** `print_number` returns the result of its last `putchar`, which the callers ignore.
