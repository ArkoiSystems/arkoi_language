<h1 align="center" id="title">Arkoi Language</h1>

![State](https://img.shields.io/github/actions/workflow/status/ArkoiSystems/arkoi_language/ci.yml?style=flat&label=Build%2FTest)
![Last Commit](https://img.shields.io/github/last-commit/ArkoiSystems/arkoi_language?style=flat&label=Last%20Commit)
![Contributors](https://img.shields.io/github/contributors/ArkoiSystems/arkoi_language?style=flat&label=Contributors)
![Visitors](https://api.visitorbadge.io/api/visitors?path=https%3A%2F%2Fgithub.com%2FArkoiSystems%2Farkoi_language&label=Repository%20Visits&countColor=%232ccce4&style=flat&labelStyle=none)
![License](https://img.shields.io/github/license/ArkoiSystems/arkoi_language?style=flat&label=License)
![Stars](https://img.shields.io/github/stars/ArkoiSystems/arkoi_language)

<p align="center" id="description">
Arkoi Language is a small toy compiler project designed to provide a hands-on experience in developing a custom programming language and its ecosystem. This project serves as both an educational tool and an exploration of compiler optimizations and language design principles.
</p>

---

## Table of Contents

- [Introduction](#introduction)
- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)

---

## Introduction

Arkoi Language is a work-in-progress toy compiler written primarily in C++. It is aimed at developers and enthusiasts who are interested in:

- Understanding compiler internals.
- Experimenting with custom language features and optimizations.
- Building a small custom ecosystem around a toy programming language.

While the project is in its early stages, it is designed to be a learning platform for anyone curious about language and compiler design.

---

## Features

- **Custom Syntax**: A unique and intuitive syntax design for the Arkoi Language.
- **Compiler Development**: Learn how a compiler is structured, from parsing to code generation.
- **Optimization Techniques**: Explore basic optimization strategies for compiled code.
- **Assembly Integration**: Includes low-level Assembly code for understanding machine-level interactions.

---

## Installation

To build and run the Arkoi compiler, follow the steps below:

### Prerequisites

- GCC 16 or newer, as C++26 with reflection is used.
- CMake 4.2 or newer.
- Ninja, which the CMake presets use.
- GNU binutils and a C compiler, as the compiler runs `as` and links through `cc` (e.g. GCC).

### Steps

1. Clone the repository:
   ```bash
   git clone https://github.com/ArkoiSystems/arkoi_language.git
   cd arkoi_language
   ```
2. Configure the project, which creates the `build` directory:
   ```bash
   cmake --preset debug
   ```
3. Build the project:

   ```bash
   cmake --build build
   ```

4. Run the compiler:

   ```bash
   ./build/arkoi <input_file>
   ```

5. Run the tests:
   ```bash
   ctest --test-dir build --output-on-failure
   ```

   The mutation tests compile 20 changed versions of every e2e program, which must only end in diagnostics. A nightly
   workflow compiles thousands of them whenever `main` has changed, other ones each night. `ARKOI_MUTANTS` sets how
   many each program gets and `ARKOI_MUTANT_SEED` sets the first one, so a failed mutant can be tried alone:
   ```bash
   ARKOI_MUTANT_SEED=1234 ARKOI_MUTANTS=1 ctest --test-dir build --output-on-failure -R MutatedProgram
   ```

   Every program is also compiled twice to check that its output doesn't change, which the nightly workflow does 50
   times. `ARKOI_REPETITIONS` sets how often.

---

## Usage

Once the Arkoi compiler is built, you can use it to compile Arkoi source files into executable binaries or intermediate representations.

### CLI Options

```
Usage: arkoi [--help] [--version] [--output VAR] [--verbose] [--json VAR] [--compile-only] [--assemble-only] [--run] [--emit-asm] [--emit-cfg] [--emit-il] [-O0] [-O1] inputs...

The Arkoi Compiler is a lightweight experimental compiler for the Arkoi
Programming Language, designed to explore a mix of Python and C programming
principles. It is primarily a learning and experimentation tool for testing
new language features, compiler techniques, and language design concepts.

Positional arguments:
  inputs               All input files that should be compiled
                        [nargs: 1 or more]

Optional arguments:
  -h, --help           Shows the help message and exits
  --version            Prints version information and exits

Input and output control (detailed usage):
  -o, --output         The name of the executable, which is "a.out" by default.
                       With "--compile-only" or "--assemble-only" it's the name of the generated file instead
  -v, --verbose        Print (on the standard error output) the commands executed to run the stages of compilation
  --json               Print (on the standard error output) every message as a JSON object.
                       It's indented by 2 spaces, unless another number is given (0 to 4), where 0 prints it on a single line [nargs=0..1]

Compilation modes (detailed usage):
  -c, --compile-only   Only compile but do not assemble.
                       For each source an assembly file ".s" is generated
  -a, --assemble-only  Only compile and assemble, but do not link.
                       For each source an object file ".o" is generated
  -r, --run            Compile, assemble, link and run the program afterwards.
                       The program is only kept if it's named with "--output"

Output control of compilation stages (detailed usage):
  --emit-asm           Emits the assembly code of each source to a file ending in ".s"
  --emit-cfg           Emits the Control-Flow-Graph of each source to a file ending in ".dot"
  --emit-il            Emits the Intermediate Language of each source to a file ending in ".il"

Optimization control (detailed usage):
  -O0                  No optimizations are performed (default)
  -O1                  Most common optimization without compromising speed for size
```

---

## Project Structure

Here is an overview of the repository structure:

```
arkoi_language/
├── CMakeLists.txt          # CMake configuration for the project
├── CMakePresets.json       # The debug and release configuration
├── include/
│   ├── arkoi_language/     # The headers of the compiler
│   │   ├── ast/            # Abstract Syntax Tree (nodes, visitor, printer)
│   │   ├── front/          # Frontend (scanner, parser, tokens)
│   │   ├── sem/            # Semantic Analysis (name and type resolution)
│   │   ├── il/             # Intermediate Language (generator, control flow graph, dataflow, verifier)
│   │   ├── opt/            # Optimization Passes
│   │   ├── x86_64/         # x86_64 Code Generation (generator, resolver, register allocator, calling convention)
│   │   └── utils/          # Driver, diagnostics and some useful utility functions
│   ├── argparse/           # Library for the command line
│   └── pretty_diagnostics/ # Library for the error messages
├── src/
│   ├── main.cpp            # Main entry of the compiler
│   └── ...                 # Same structure as the include directory
├── tests/
│   ├── arkoi_language/     # Unit tests, with the same structure as the include directory
│   │   ├── e2e/            # End to end tests of the programs and their mutants, stopping, the CLI and the examples
│   │   ├── front/          # Tests of the scanner and the parser, with their snapshots
│   │   └── ...
│   ├── support/            # Code that is shared by the tests
│   └── CMakeLists.txt      # CMake configuration for the tests
├── example/                # Programs that show the language, each with the output it prints
│   ├── hello_world/        # Prints a greeting
│   ├── mandelbrot/         # Draws the Mandelbrot set as text
│   └── ...                 # Fibonacci, factorial, FizzBuzz and primes
├── mkdocs/                 # The documentation of the language and the compiler
└── scripts/                # Scripts for the development
```

---

## Roadmap

There is a separate [ROADMAP.md](ROADMAP.md) file that lists the planned features and improvements for the compiler.

---

## Contributing

We welcome contributions to improve the Arkoi Language project! Here’s how you can get involved:

1. Clone the repository and create a new branch for your feature or bugfix.
2. Write clear and concise commit messages explaining your changes.
3. Submit a pull request to the `main` branch.

The C++ code is formatted with clang-format, and unformatted code is rejected. Install the pinned version with
[uv](https://docs.astral.sh/uv/) and enable the hook, which checks the staged files before every commit:

```bash
uv venv && uv pip install -r requirements-dev.txt
git config core.hooksPath .githooks
```

It's also checked with clang-tidy, which needs a configured build directory:

```bash
scripts/lint.py
```

Please make sure to follow the [contribution guidelines](CODE_OF_CONDUCT.md).

---

## Credits

This repository uses the following open-source projects:

- [Google Test](https://github.com/google/googletest)
- [argparse](https://github.com/p-ranav/argparse/)
- [pretty_diagnostics](https://github.com/Excse/pretty_diagnostics)

---

## License

This project is licensed under the BSD 3-Clause License. See the [LICENSE](LICENSE.txt) file for details.

---

<p align="center">
Happy coding with Arkoi Language! 🚀
</p>
