# Mandelbrot

Draws the Mandelbrot set as text, 60 characters wide and 25 lines high.

## How it works

Arkoi has no standard library yet, so it prints with `putchar` from libc, which it declares with `extern`. Every program is linked with libc, so the declaration is all it needs:

```arkoi
extern fun[c] putchar(c @s32) @s32
```

Every character stands for a point c in the complex plane. `shade` repeats `z = z * z + c`, starting at 0, and counts the steps until `z` leaves the circle of radius 2. Points that leave quickly get a light character, and points that stay for all 30 steps belong to the set and get `#`. The real and the imaginary part are separate `@f64` variables, as Arkoi has no complex numbers.

## Running it

Compile and run it in one step, or with the optimizations turned on:

```bash
arkoi example/mandelbrot/mandelbrot.ark --run
arkoi example/mandelbrot/mandelbrot.ark -O1 --run
```

Build a program to run it later:

```bash
arkoi example/mandelbrot/mandelbrot.ark --output mandelbrot
./mandelbrot
```

Compare the output with `mandelbrot.out`, which holds exactly what the program prints. The tests do the same at `-O0` and `-O1`:

```bash
arkoi example/mandelbrot/mandelbrot.ark --run | diff - example/mandelbrot/mandelbrot.out
```

Look at what the compiler generates. This writes the assembly (`.s`), the intermediate language (`.il`) and the control flow graph (`.dot`) next to the program, which git ignores:

```bash
arkoi example/mandelbrot/mandelbrot.ark --compile-only --emit-il --emit-cfg
```

## Limitations

- **No explicit conversions:** the integer coordinates of the loops become floating-point numbers by assigning them to variables of the type `@f64`, as in `real @f64 = column`.
- **No constants:** the size of the picture and the number of steps are written as numbers in the code.
