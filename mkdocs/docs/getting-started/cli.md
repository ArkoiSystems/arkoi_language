# CLI usage

Arkoi builds a single compiler executable. The CLI is centered around compiling one or more `.ark` inputs and selecting which pipeline stages should run.

## Basic usage

```bash
arkoi [options] <inputs...>
```

## Common options

- `-h`, `--help` shows the help text
- `--version` prints the compiler version
- `-o`, `--output <file>` sets the name of the executable, which is `a.out` by default. With `-c` or `-a` and a single source, it's the name of the generated file instead
- `-v`, `--verbose` prints the commands used during compilation
- `--json [indent]` prints every message as a JSON object, which is indented by 2 spaces unless another number is given
- `-c`, `--compile-only` only generates a `.s` file for each source
- `-a`, `--assemble-only` only generates a `.o` file for each source
- `-r`, `--run` runs the program after linking, and only keeps it if it's named with `--output`
- `-l`, `--library <name>` links a library, such as `-lm` for the mathematical functions of C. It can be given several times
- `--no-libc` links without libc, where the compiler generates the start of the program, which exits with the result of `main`
- `--emit-asm` writes `.s` files
- `--emit-cfg` writes `.dot` control-flow graph files
- `--emit-il` writes `.il` files
- `-O0` performs no optimizations, which is the default
- `-O1` performs the most common optimizations

Without `--output`, all of these files are written next to their source, except for the executable. Other files are only temporary. An output never overwrites one of the inputs, and nothing is written for a source with errors.

## Typical workflow

1. Build the compiler.
2. Run it on a source file.
3. Use `--emit-il`, `--emit-cfg`, or `--emit-asm` when you want to inspect the pipeline.
4. Use `--run` when you want the produced binary executed immediately.

## Examples

Compile and run a program:

```bash
arkoi example/hello_world/hello_world.ark --run
```

Generate assembly without linking:

```bash
arkoi example/hello_world/hello_world.ark --compile-only
```

Generate an object file, for example to link it into a [C program](functions.md#calling-from-c):

```bash
arkoi library.ark --assemble-only --output library.o
```

Emit intermediate language and a CFG:

```bash
arkoi example/hello_world/hello_world.ark --emit-il --emit-cfg
```

Use a custom output name:

```bash
arkoi example/hello_world/hello_world.ark --output hello
```

## JSON messages

With `--json`, every message is a JSON object on the standard error output, so other programs can read it:

```bash
arkoi program.ark --json
```

This is the message for an unknown variable:

```json
{
  "severity": "error",
  "code": "E3002",
  "message": "The variable 'missing' was not found",
  "labels": [
    {
      "text": "No variable with this name is visible here",
      "path": "program.ark",
      "start": { "line": 1, "column": 11, "index": 28 },
      "end": { "line": 1, "column": 18, "index": 35 }
    }
  ],
  "notes": [],
  "helps": []
}
```

The number of spaces for the indentation can be set from 0 to 4, where the default is 2. With `--json 0`, every message is on its own line, which is easier to read for programs.

- `severity` is `error`, `info` or `bug`, where `info` is only used with `--verbose`, and `bug` is a mistake in the compiler itself
- `code` is the error code, the name of the stage for `info`, or `null` for `bug`
- `line`, `column` and `index` start at 0, and `end` is the first position behind the marked text

Nothing is printed if there are no messages. Wrong arguments are always reported as plain text. With `--run`, the program can also write to the standard error output.

## Notes

The compiler is built as `build/arkoi`. Assembling requires `as` from the GNU binutils, and linking a C compiler as `cc` (e.g. GCC), which adds the start of the program and libc. With `--no-libc`, `cc` links without both.