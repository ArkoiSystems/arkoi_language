# Hello world

Prints `Hello world`.

## How it works

Arkoi has no standard library yet, so it prints with `putchar` from libc, which it declares with `extern`. Every program is linked with libc, so the declaration is all it needs:

```arkoi
extern fun[c] putchar(c @s32) @s32
```

Without text literals, the text is printed one character at a time, with a character literal such as `'H'` for each.

## Running it

Compile and run it in one step, or with the optimizations turned on:

```bash
arkoi example/hello_world/hello_world.ark --run
arkoi example/hello_world/hello_world.ark -O1 --run
```

Build a program to run it later:

```bash
arkoi example/hello_world/hello_world.ark --output hello_world
./hello_world
```

Compare the output with `hello_world.out`, which holds exactly what the program prints. The tests do the same at `-O0` and `-O1`:

```bash
arkoi example/hello_world/hello_world.ark --run | diff - example/hello_world/hello_world.out
```

Look at what the compiler generates. This writes the assembly (`.s`), the intermediate language (`.il`) and the control flow graph (`.dot`) next to the program, which git ignores:

```bash
arkoi example/hello_world/hello_world.ark --compile-only --emit-il --emit-cfg
```

## Limitations

- **No text literals:** each character needs its own `putchar`. Text literals for C functions are the next step of the roadmap, which turns this into `puts("Hello world")`.
