#!/usr/bin/env python3
"""Runs clang-tidy on the source files, or only on the given ones.

Clang doesn't support the reflection of C++26 yet, which two headers need: our annotated reports and the annotations of
pretty_diagnostics. Clang reads copies of them without reflection instead, while the real headers stay untouched.
"""

import argparse
import json
import os
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT_PATH = Path(__file__).resolve().parent.parent

REPORTS_PATH = ROOT_PATH / "include/arkoi_language/utils/reports.hpp"
CLANG_TIDY_PATH = ROOT_PATH / ".venv/bin/clang-tidy"

JOBS = max(1, (os.cpu_count() or 1) * 2 // 3)

ANNOTATION = re.compile(r"\[\[\s*=.*?\]\]", re.DOTALL)
FINDING_START = re.compile(r"^(?=/\S+:\d+:\d+: (?:warning|error): )", re.MULTILINE)
GCC_ONLY_FLAG = re.compile(r" (-freflection|-W\S+)")

ANNOTATIONS_STUB = """
namespace pretty_diagnostics {
template <typename Type>
concept AnnotatedReport = std::is_class_v<Type>;

template <AnnotatedReport Type>
[[nodiscard]] Report create_report(const Type& values);
} // namespace pretty_diagnostics
"""


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("files", nargs="*", type=Path, help="source files to check (default: all)")
    parser.add_argument("--build", type=Path, default=ROOT_PATH / "build", help="configured build directory")
    parser.add_argument("--checks", help="checks to use in addition to the ones in .clang-tidy")
    parser.add_argument("--fix", action="store_true", help="apply the fixes that clang-tidy suggests")
    return parser.parse_args()


def find_annotations(build: Path) -> Path:
    """Finds the annotations of the pretty_diagnostics that the build uses."""

    cache = (build / "CMakeCache.txt").read_text()

    if package := re.search(r"^pretty_diagnostics_DIR:PATH=(.+)$", cache, re.MULTILINE):
        for directory in Path(package[1]).parents:
            header = directory / "include/pretty_diagnostics/annotations.hpp"
            if header.exists():
                return header

    sys.exit("The annotations of pretty_diagnostics weren't found")


def reports_without_reflection() -> str:
    """Replaces the annotations with spaces, so that every finding keeps its line and column."""

    return ANNOTATION.sub(lambda match: re.sub(r"[^\n]", " ", match[0]), REPORTS_PATH.read_text())


def annotations_without_reflection(annotations: Path) -> str:
    """Keeps the includes, as other files rely on them, and replaces the rest with the stub."""

    includes = re.findall(r"^#include (?!<meta>).+$", annotations.read_text(), re.MULTILINE)

    return "\n".join(["#pragma once", *includes, ANNOTATIONS_STUB])


def write_overlay(build: Path, output: Path, fix: bool) -> Path:
    """Writes the copies of the headers, and the overlay that makes Clang read them."""

    annotations = find_annotations(build)
    copies = {
        REPORTS_PATH: reports_without_reflection(),
        annotations: annotations_without_reflection(annotations),
    }

    roots = []
    for header, content in copies.items():
        copy = output / header.name
        copy.write_text(content)
        roots.append({"type": "file", "name": str(header), "external-contents": str(copy)})

    # Findings are reported for the real header. A fix has to change the copy though, as it would otherwise 
    # overwrite the real header with the version that has no annotations.
    overlay = output / "overlay.yaml"
    overlay.write_text(json.dumps({"version": 0, "use-external-names": fix, "roots": roots}))

    return overlay


def write_compile_commands(build: Path, output: Path) -> list[Path]:
    """Writes the compile commands without the flags that only GCC knows, and returns our own source files."""

    commands = json.loads((build / "compile_commands.json").read_text())
    commands = [command for command in commands if not Path(command["file"]).is_relative_to(build)]
    
    for command in commands:
        command["command"] = GCC_ONLY_FLAG.sub("", command["command"])

    (output / "compile_commands.json").write_text(json.dumps(commands))

    return [Path(command["file"]) for command in commands]


def select_files(files: list[Path], wanted: list[Path]) -> list[Path]:
    if not wanted:
        return files

    selected = {file.resolve() for file in wanted}
    if unknown := selected.difference(files):
        names = ", ".join(sorted(file.name for file in unknown))
        sys.exit(f"Only source files can be checked, headers are checked with the files that include them: {names}")

    return sorted(selected)


def run_clang_tidy(command: list, files: list[Path], jobs: int) -> bool:
    """Prints every finding once, although a header is checked with every file that includes it."""

    def lint(file: Path) -> subprocess.CompletedProcess:
        return subprocess.run([*command, file], capture_output=True, text=True, check=False)

    succeeded = True
    printed = set()
    
    with ThreadPoolExecutor(jobs) as executor:
        for result in executor.map(lint, files):
            for finding in FINDING_START.split(result.stdout):
                if finding not in printed:
                    printed.add(finding)
                    print(finding, end="")

            if result.returncode != 0:
                succeeded = False
                # Without a finding, clang-tidy itself failed (e.g. because of a wrong configuration)
                if not result.stdout.strip():
                    print(result.stderr, file=sys.stderr)

    return succeeded


def main() -> int:
    arguments = parse_arguments()

    build = arguments.build.resolve()
    if not (build / "compile_commands.json").exists():
        sys.exit(f"{build} isn't configured, run: cmake --preset debug")
    if not CLANG_TIDY_PATH.exists():
        sys.exit(f"{CLANG_TIDY_PATH} is missing, run: uv venv && uv pip install -r requirements-dev.txt")

    output = build / "lint"
    output.mkdir(exist_ok=True)

    overlay = write_overlay(build, output, arguments.fix)
    files = select_files(write_compile_commands(build, output), arguments.files)

    command = [CLANG_TIDY_PATH, "-p", output, f"--vfsoverlay={overlay}", "--quiet"]
    if arguments.checks:
        command.append(f"--checks={arguments.checks}")
    if arguments.fix:
        command.append("--fix")

    # Fixing the same header for several files at once would damage it
    jobs = 1 if arguments.fix else JOBS
    exit_code = 0 if run_clang_tidy(command, files, jobs) else 1

    return exit_code


if __name__ == "__main__":
    sys.exit(main())
