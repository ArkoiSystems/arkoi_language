# Installation

This page covers the minimum needed to build Arkoi locally and run the compiler against an example program.

## Requirements

- Git
- CMake
- Ninja
- GCC 16 or newer, as C++26 with reflection is used

## Quick path

If you have the prerequisites, the shortest path is:

```bash
git clone https://github.com/ArkoiSystems/arkoi_language
cd arkoi_language
cmake --preset debug
cmake --build build
./build/arkoi_language_app example/hello_world/hello_world.ark
```

## Run the compiler

The build produces the executable `arkoi_language_app`. Run it against one or more `.ark` files:

```bash
./build/arkoi_language_app example/hello_world/hello_world.ark
```

## Test

```bash
ctest --test-dir build --output-on-failure
```

## Next

Read the [overview](overview.md) to understand the language design, then move to the [syntax reference](syntax.md) for the exact forms.
