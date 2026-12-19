#!/usr/bin/env python3
"""Runs clang-tidy on the source files, or only on the given ones.

Clang doesn't support the reflection of C++26 yet, so it rejects the annotations of our reports. It reads a copy of them
without annotations instead, while the real header stays untouched.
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

OWN_SOURCES = [ROOT_PATH / "src/arkoi_language", ROOT_PATH / "src/main.cpp", ROOT_PATH / "tests"]

JOBS = max(1, (os.cpu_count() or 1) * 2 // 3)

ANNOTATION = re.compile(r"\[\[\s*=.*?\]\]", re.DOTALL)
FINDING_START = re.compile(r"^(?=/\S+:\d+:\d+: (?:warning|error): )", re.MULTILINE)
GCC_ONLY_FLAG = re.compile(r" (-freflection|-W\S+)")


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("files", nargs="*", type=Path, help="source files to check (default: all)")
    parser.add_argument("--build", type=Path, default=ROOT_PATH / "build", help="configured build directory")
    parser.add_argument("--checks", help="checks to use in addition to the ones in .clang-tidy")
    parser.add_argument("--fix", action="store_true", help="apply the fixes that clang-tidy suggests")
    return parser.parse_args()


def reports_without_annotations() -> str:
    """Replaces the annotations with spaces, so that every finding keeps its line and column."""

    return ANNOTATION.sub(lambda match: re.sub(r"[^\n]", " ", match[0]), REPORTS_PATH.read_text())


def write_overlay(output: Path, fix: bool) -> Path:
    """Writes the copy of the reports, and the overlay that makes Clang read it."""

    copy = output / REPORTS_PATH.name
    copy.write_text(reports_without_annotations())

    # Findings are reported for the real header. A fix has to change the copy though, as it would otherwise
    # overwrite the real header with the version that has no annotations.
    overlay = output / "overlay.yaml"
    overlay.write_text(json.dumps({
        "version": 0,
        "use-external-names": fix,
        "roots": [{"type": "file", "name": str(REPORTS_PATH), "external-contents": str(copy)}],
    }))

    return overlay


def is_own_source(file: Path) -> bool:
    return any(file.is_relative_to(source) for source in OWN_SOURCES)


def write_compile_commands(build: Path, output: Path) -> list[Path]:
    """Writes the compile commands without the flags that only GCC knows, and returns our own source files."""

    commands = json.loads((build / "compile_commands.json").read_text())
    commands = [command for command in commands if is_own_source(Path(command["file"]))]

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
        sys.exit(f"Only our own source files can be checked, headers are checked with the files that include them: {names}")

    return sorted(selected)


def run_clang_tidy(command: list, files: list[Path], jobs: int) -> bool:
    """Prints every finding once, although a header is checked with every file that includes it."""

    def lint(file: Path) -> subprocess.CompletedProcess:
        return subprocess.run([*command, file], capture_output=True, text=True, check=False)

    succeeded = True
    printed = set()

    with ThreadPoolExecutor(jobs) as executor:
        for result in executor.map(lint, files):
            if result.returncode != 0:
                succeeded = False
                # Without a finding, clang-tidy itself failed (e.g. because of a wrong configuration)
                if not FINDING_START.search(result.stdout):
                    sys.exit(result.stderr)

            for finding in FINDING_START.split(result.stdout):
                if finding not in printed:
                    printed.add(finding)
                    print(finding, end="")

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

    overlay = write_overlay(output, arguments.fix)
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
