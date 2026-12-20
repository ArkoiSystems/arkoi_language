# CLI usage

Arkoi builds a single compiler executable. The CLI is centered around compiling one or more `.ark` inputs and selecting which pipeline stages should run.

## Basic usage

```bash
arkoi_language [options] <inputs...>
```

## Common options

- `-h`, `--help` shows the help text
- `--version` prints the compiler version
- `-o`, `--output <file>` sets the name of the executable, which is `a.out` by default. With `-c` or `-a` and a single source, it's the name of the generated file instead
- `-v`, `--verbose` prints the commands used during compilation
- `-c`, `--compile-only` only generates a `.s` file for each source
- `-a`, `--assemble-only` only generates a `.o` file for each source
- `-r`, `--run` runs the program after linking, and only keeps it if it's named with `--output`
- `--emit-asm` writes `.s` files
- `--emit-cfg` writes `.dot` control-flow graph files
- `--emit-il` writes `.il` files

Without `--output`, all of these files are written next to their source, except for the executable. Other files are only temporary. An output never overwrites one of the inputs, and nothing is written for a source with errors.

## Typical workflow

1. Build the compiler.
2. Run it on a source file.
3. Use `--emit-il`, `--emit-cfg`, or `--emit-asm` when you want to inspect the pipeline.
4. Use `--run` when you want the produced binary executed immediately.

## Examples

Compile and run a program:

```bash
arkoi_language example/hello_world/hello_world.ark --run
```

Generate assembly without linking:

```bash
arkoi_language example/hello_world/hello_world.ark --compile-only
```

Emit intermediate language and a CFG:

```bash
arkoi_language example/hello_world/hello_world.ark --emit-il --emit-cfg
```

Use a custom output name:

```bash
arkoi_language example/hello_world/hello_world.ark --output hello
```

## Notes

The examples call the compiler `arkoi_language`, which is built as `build/arkoi_language_app`. Assembling and linking requires `as` and `ld` from the GNU binutils.