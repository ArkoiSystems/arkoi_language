# FizzBuzz

Prints the numbers from 1 to 30, where multiples of 3 become `Fizz`, multiples of 5 `Buzz`, and multiples of both `FizzBuzz`.

## How it works

Arkoi has no standard library yet, so it prints with `putchar` and `puts` from libc, which it declares with `extern`. Every program is linked with libc, so the declarations are all it needs:

```arkoi
extern fun[c] putchar(c @s32) @s32
extern fun[c] puts(text @*u8) @s32
```

A chain of `if`, `else if` and `else` decides what to print for each number. Multiples of 15 come first, as they are also multiples of 3 and 5. `puts` prints the words, such as `puts("Fizz")`, and ends the line itself. Numbers are printed by `print_number`, which calls itself with the number divided by 10 before it prints the last digit, so the digits come out from left to right.

## Running it

Compile and run it in one step, or with the optimizations turned on:

```bash
arkoi example/fizzbuzz/fizzbuzz.ark --run
arkoi example/fizzbuzz/fizzbuzz.ark -O1 --run
```

Build a program to run it later:

```bash
arkoi example/fizzbuzz/fizzbuzz.ark --output fizzbuzz
./fizzbuzz
```

Compare the output with `fizzbuzz.out`, which holds exactly what the program prints. The tests do the same at `-O0` and `-O1`:

```bash
arkoi example/fizzbuzz/fizzbuzz.ark --run | diff - example/fizzbuzz/fizzbuzz.out
```

Look at what the compiler generates. This writes the assembly (`.s`), the intermediate language (`.il`) and the control flow graph (`.dot`) next to the program, which git ignores:

```bash
arkoi example/fizzbuzz/fizzbuzz.ark --compile-only --emit-il --emit-cfg
```

## Limitations

- **No `%`:** the remainder is computed by `remainder(a, b)`, as `a - a / b * b`.
- **No shared code between files:** files can't call each other's functions yet, so the example defines `print_number` and `remainder` itself, just like the other examples.
- **Every function returns a value:** `print_number` returns the result of its last `putchar`, which the callers ignore.
- **Numbers can't become texts:** there is no way yet to turn a number into a text, so `print_number` prints it digit by digit.
