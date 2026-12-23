# Hello world

Prints `Hello world`.

## How it works

Arkoi has no standard library yet, so it prints with `puts` from libc, which it declares with `extern`. Every program is linked with libc, so the declaration is all it needs:

```arkoi
extern fun[c] puts(text @*u8) @s32
```

The text literal `"Hello world"` has the type `@*u8`, which is a `const char*` for C: the address of its bytes, which end with a zero byte. `puts` prints them and ends the line.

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

- **Texts can only be passed on:** a text can go into a variable, an argument or a returned value, but Arkoi can't read its bytes, join it with another one or compare it yet. Its type `@*u8` only lasts until Arkoi has its own type for texts.
