# Examples

The folder `example/` contains programs that show the language. Each one prints its result with `putchar` from libc, which it declares with [`extern`](functions.md#calling-c-functions). Run one with:

```bash
arkoi example/mandelbrot/mandelbrot.ark --run
```

Next to each program, a file with the extension `.out` holds what it prints, and the tests check that it still does. Each folder also has a README, which explains how the program works, how to run it and what it works around.

## Hello world

`example/hello_world/hello_world.ark` prints `Hello world`. Until Arkoi has text literals, it prints one character at a time:

```arkoi
extern fun[c] putchar(c @s32) @s32

fun main() @s32:
    putchar('H')
    putchar('e')
    # ...
    putchar('\n')
    return 0
```

## Fibonacci and factorial

`example/fibonacci/fibonacci.ark` prints the first 20 Fibonacci numbers, which it computes recursively. `example/factorial/factorial.ark` prints the factorials from 1 to 12, once computed recursively and once with a loop, and checks that both agree.

Both print numbers with a small recursive function, which prints the higher digits first:

```arkoi
fun print_number(n @u32) @s32:
    if n >= 10:
        print_number(n / 10)
    return putchar('0' + remainder(n, 10))
```

Arkoi doesn't have the operator `%` yet, so the examples compute the remainder with `a - a / b * b`. Files can't share functions yet either, so every example defines the functions it needs itself.

## FizzBuzz

`example/fizzbuzz/fizzbuzz.ark` prints the numbers from 1 to 30, where multiples of 3 become `Fizz`, multiples of 5 `Buzz`, and multiples of both `FizzBuzz`. It shows a chain of `if`, `else if` and `else`.

## Primes

`example/primes/primes.ark` prints all prime numbers below 100, ten per line. A function that returns `@bool` tries every divisor up to the square root, and returns from inside the loop as soon as one divides the number.

## Mandelbrot

`example/mandelbrot/mandelbrot.ark` draws the Mandelbrot set as text:

```text
                 .........................
             ......................*+.........
          ........................+++++#.........
       ..........................+++#*+++...........
     .........................++++*####*++............
    ......................++++++++*####*++++++*........
   .....................+++*##**##########******........
  ....................++++**##################*++........
 ............+*+++++++++++*###################*+*.........
............+++****#*++++*#####################*++.........
...........++++*#######**#######################+..........
.....++++++****################################++..........
#############################################*+++...........
```

For each character, it repeats `z = z * z + c` with floating-point numbers, and picks the character by how many steps it takes until `z` leaves the circle of radius 2. The integer coordinates of the loops become floating-point numbers when they are assigned to variables of the type `@f64`.
