# Installation

This page covers the minimum needed to build Arkoi locally and run the compiler against an example program.

## Requirements

- Git
- CMake 4.2 or newer
- Ninja, which the CMake presets use
- GCC 16 or newer, as C++26 with reflection is used
- GNU binutils and a C compiler, as the compiler runs `as` and links through `cc` (e.g. GCC)

## Quick path

If you have the prerequisites, the shortest path is:

```bash
git clone https://github.com/ArkoiSystems/arkoi_language
cd arkoi_language
cmake --preset debug
cmake --build build
./build/arkoi example/hello_world/hello_world.ark
```

## Run the compiler

The build produces the executable `arkoi`. Run it against one or more `.ark` files:

```bash
./build/arkoi example/hello_world/hello_world.ark
```

## Install the compiler

Use the release build to install the compiler, as the debug build is slower and contains additional checks:

```bash
cmake --preset release
cmake --build cmake-build-release
cmake --install cmake-build-release --prefix ~/.local
```

This copies `arkoi` to `~/.local/bin`, which must be in your `PATH`. To install it for all users, run the last command with `sudo` and the prefix `/usr/local`.

The compiler is the only thing that gets installed. It belongs to the component `compiler`, so `--component compiler` selects it explicitly.

## Test

```bash
ctest --test-dir build --output-on-failure
```

## Next

Read the [overview](overview.md) to understand the language design, then move to the [syntax reference](syntax.md) for the exact forms.
