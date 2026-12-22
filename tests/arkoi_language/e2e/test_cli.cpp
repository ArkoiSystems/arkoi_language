#include <algorithm>
#include <cstdlib>
#include <filesystem>
#include <format>
#include <fstream>
#include <sstream>
#include <string>
#include <sys/wait.h>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "../../support/temporary_directory.hpp"

using testing::ElementsAre;
using testing::HasSubstr;
using testing::IsEmpty;
using testing::Not;
using testing::StartsWith;

static const std::string EXAMPLE = "example/hello_world/hello_world.ark";
static const std::string EMPTY_PROGRAM = "fun main() @s32:\n    return 0\n";
static const std::filesystem::path C_INTEROP = std::filesystem::path(TEST_PATH) / "arkoi_language/e2e/c_interop";
static const std::filesystem::path EXAMPLES = EXAMPLE_PATH;

// Every test runs the compiler in its own directory, which contains the example of the documentation.
class CommandLine : public TemporaryDirectoryTest {
protected:
    void SetUp() override {
        std::filesystem::create_directories(_directory.path() / "temporary");
        write(EXAMPLE, EMPTY_PROGRAM);
    }

    void write(const std::filesystem::path& path, const std::string& contents) const {
        std::filesystem::create_directories((_directory.path() / path).parent_path());
        std::ofstream(_directory.path() / path) << contents;
    }

    [[nodiscard]] std::string read(const std::filesystem::path& path) const {
        std::stringstream contents;
        contents << std::ifstream(_directory.path() / path).rdbuf();
        return contents.str();
    }

    [[nodiscard]] int run(const std::string& command) const {
        const auto line =
            std::format("cd '{}' && TMPDIR=\"$PWD/temporary\" {} > output 2>&1", _directory.path().string(), command);
        return WEXITSTATUS(std::system(line.c_str()));
    }

    [[nodiscard]] int compile(const std::string& arguments) const {
        return run(std::format("'{}' {}", COMPILER_PATH, arguments));
    }

    [[nodiscard]] std::vector<std::string> created_files() const {
        std::vector<std::string> files;
        for (const auto& entry : std::filesystem::recursive_directory_iterator(_directory.path())) {
            const auto path = entry.path().lexically_relative(_directory.path()).string();
            if (entry.is_regular_file() && entry.path().extension() != ".ark" && path != "output") {
                files.push_back(path);
            }
        }

        std::ranges::sort(files);
        return files;
    }
};

TEST_F(CommandLine, CreatesAnExecutable) {
    EXPECT_EQ(compile(EXAMPLE), 0);
    EXPECT_THAT(created_files(), ElementsAre("a.out"));
    EXPECT_EQ(run("./a.out"), 0);
}

TEST_F(CommandLine, OutputNamesTheExecutable) {
    EXPECT_EQ(compile(EXAMPLE + " --output hello"), 0);
    EXPECT_THAT(created_files(), ElementsAre("hello"));
    EXPECT_EQ(run("./hello"), 0);
}

TEST_F(CommandLine, OutputNamesTheAssembly) {
    EXPECT_EQ(compile(EXAMPLE + " --compile-only --output hello.asm"), 0);
    EXPECT_THAT(created_files(), ElementsAre("hello.asm"));
    EXPECT_THAT(read("hello.asm"), HasSubstr("\"main\":"));
}

TEST_F(CommandLine, OutputNamesTheObjectFile) {
    EXPECT_EQ(compile(EXAMPLE + " --assemble-only --output hello.obj"), 0);
    EXPECT_THAT(created_files(), ElementsAre("hello.obj"));
}

TEST_F(CommandLine, OutputCantNameSeveralFiles) {
    write("other.ark", "fun other() @s32:\n    return 0\n");

    for (const std::string mode : { "--compile-only", "--assemble-only" }) {
        EXPECT_EQ(compile(std::format("{} other.ark --output hello {}", EXAMPLE, mode)), 1);
        EXPECT_THAT(read("output"), HasSubstr("--output can only name a single file"));
        EXPECT_THAT(created_files(), IsEmpty());
    }
}

TEST_F(CommandLine, NeverOverwritesAnInput) {
    const std::vector<std::string> paths = {
        "program.ark", "program.s", "program.o", "program.il", "program.dot", "a.out",
    };
    for (const auto& path : paths) {
        write(path, EMPTY_PROGRAM);
    }
    std::filesystem::create_symlink("program.ark", _directory.path() / "link");

    for (const std::string arguments : {
             "program.ark --output program.ark",
             "program.ark --output ./program.ark",
             "program.ark --output link",
             "program.ark --output program.ark --run",
             "program.ark --output program.ark --compile-only",
             "program.s --compile-only",
             "program.s --emit-asm",
             "program.o --assemble-only",
             "program.il --emit-il",
             "program.dot --emit-cfg",
             "a.out",
         }) {
        EXPECT_EQ(compile(arguments), 1) << arguments;
        EXPECT_THAT(read("output"), HasSubstr("E0007")) << arguments;
    }

    for (const auto& path : paths) {
        EXPECT_EQ(read(path), EMPTY_PROGRAM) << path;
    }
}

TEST_F(CommandLine, ErrorsKeepTheExistingFiles) {
    write("program.ark", "fun main() @s32:\n    return missing\n");
    const std::vector<std::string> paths = { "program.s", "program.il", "program.dot" };
    for (const auto& path : paths) {
        write(path, "from the last success");
    }

    EXPECT_EQ(compile("program.ark --compile-only --emit-il --emit-cfg"), 1);
    for (const auto& path : paths) {
        EXPECT_EQ(read(path), "from the last success") << path;
    }
}

TEST_F(CommandLine, RunLeavesNoFiles) {
    write("program.ark", "fun main() @s32:\n    return 42\n");

    EXPECT_EQ(compile("program.ark --run"), 42);
    EXPECT_THAT(created_files(), IsEmpty());
}

TEST_F(CommandLine, RunKeepsAnExistingExecutable) {
    write("a.out", "from another program");

    EXPECT_EQ(compile(EXAMPLE + " --run"), 0);
    EXPECT_EQ(read("a.out"), "from another program");
}

TEST_F(CommandLine, RunKeepsTheNamedExecutable) {
    EXPECT_EQ(compile(EXAMPLE + " --run --output hello"), 0);
    EXPECT_THAT(created_files(), ElementsAre("hello"));
}

TEST_F(CommandLine, CompileOnlyCreatesTheAssembly) {
    EXPECT_EQ(compile(EXAMPLE + " --compile-only"), 0);
    EXPECT_THAT(created_files(), ElementsAre("example/hello_world/hello_world.s"));
    EXPECT_THAT(read("example/hello_world/hello_world.s"), HasSubstr("\"main\":"));

    EXPECT_EQ(compile(EXAMPLE + " --compile-only --emit-asm"), 0);
    EXPECT_THAT(created_files(), ElementsAre("example/hello_world/hello_world.s"));
}

TEST_F(CommandLine, AssembleOnlyCreatesTheObjectFile) {
    EXPECT_EQ(compile(EXAMPLE + " --assemble-only"), 0);
    EXPECT_THAT(created_files(), ElementsAre("example/hello_world/hello_world.o"));
}

TEST_F(CommandLine, EmitsTheRequestedFiles) {
    EXPECT_EQ(compile(EXAMPLE + " --emit-il --emit-cfg"), 0);
    EXPECT_THAT(created_files(),
                ElementsAre("a.out", "example/hello_world/hello_world.dot", "example/hello_world/hello_world.il"));

    EXPECT_EQ(compile(EXAMPLE + " --emit-asm"), 0);
    EXPECT_THAT(read("example/hello_world/hello_world.s"), HasSubstr("\"main\":"));
}

// The assembly next to the source can be from an older version of it
TEST_F(CommandLine, IgnoresExistingAssembly) {
    write("example/hello_world/hello_world.s", "outdated");

    EXPECT_EQ(compile(EXAMPLE + " --run"), 0);
    EXPECT_EQ(read("example/hello_world/hello_world.s"), "outdated");
}

TEST_F(CommandLine, AcceptsSeveralInputs) {
    write("first/program.ark", EMPTY_PROGRAM);
    write("second/program.ark", "fun other() @s32:\n    return 0\n");

    EXPECT_EQ(compile("first/program.ark second/program.ark --assemble-only"), 0);
    EXPECT_THAT(created_files(), ElementsAre("first/program.o", "second/program.o"));
}

TEST_F(CommandLine, LinksSeveralInputs) {
    write("main.ark", "fun main() @s32:\n    return 5\n");
    write("other.ark", "fun other() @s32:\n    return 0\n");

    EXPECT_EQ(compile("main.ark other.ark --run"), 5);
    EXPECT_EQ(compile("other.ark main.ark --run"), 5);
}

TEST_F(CommandLine, OnlyGeneratesAStartWithoutLibc) {
    write("other.ark", "fun other() @s32:\n    return 0\n");

    EXPECT_EQ(compile(EXAMPLE + " other.ark --compile-only"), 0);
    EXPECT_THAT(read("example/hello_world/hello_world.s"), Not(HasSubstr("_start")));

    EXPECT_EQ(compile(EXAMPLE + " other.ark --compile-only --no-libc"), 0);
    EXPECT_THAT(read("example/hello_world/hello_world.s"), HasSubstr("_start:"));
    EXPECT_THAT(read("other.s"), Not(HasSubstr("_start")));
}

TEST_F(CommandLine, RunsWithoutLibc) {
    write("main.ark", "fun main() @s32:\n    return 5\n");
    write("other.ark", "fun other() @s32:\n    return 0\n");

    EXPECT_EQ(compile("main.ark other.ark --run --no-libc"), 5);
}

TEST_F(CommandLine, LinksLibraries) {
    EXPECT_EQ(compile(EXAMPLE + " -lm -l m --library m --library=m --run"), 0) << read("output");
}

TEST_F(CommandLine, ReportsAMissingLibrary) {
    EXPECT_EQ(compile(EXAMPLE + " -lmissing_arkoi_library"), 1);
    EXPECT_THAT(read("output"), HasSubstr("E0004"));
    EXPECT_THAT(read("output"), HasSubstr("missing_arkoi_library"));
}

TEST_F(CommandLine, RequiresExactlyOneMain) {
    write("first.ark", "fun first() @s32:\n    return 0\n");
    write("second.ark", "fun second() @s32:\n    return 0\n");

    EXPECT_EQ(compile("first.ark second.ark"), 1);
    EXPECT_THAT(read("output"), HasSubstr("E0008"));

    write("first.ark", EMPTY_PROGRAM);
    write("second.ark", EMPTY_PROGRAM);

    EXPECT_EQ(compile("first.ark second.ark"), 1);
    EXPECT_THAT(read("output"), HasSubstr("multiple definition of `main'"));
}

TEST_F(CommandLine, AcceptsSpecialCharactersInPaths) {
    write("a 'b' \"c\" $(touch marker).ark", "fun main() @s32:\n    return 5\n");

    EXPECT_EQ(compile("*.ark --run"), 5);
    EXPECT_THAT(created_files(), IsEmpty());
}

TEST_F(CommandLine, ReportsMissingAndUnwritableFiles) {
    EXPECT_EQ(compile("missing.ark"), 1);
    EXPECT_THAT(read("output"), HasSubstr("E0001"));

    EXPECT_EQ(compile(EXAMPLE + " --output missing/hello"), 1);
    EXPECT_THAT(read("output"), HasSubstr("E0002"));

    EXPECT_EQ(compile(EXAMPLE + " --output example"), 1);
    EXPECT_THAT(read("output"), HasSubstr("E0002"));
}

TEST_F(CommandLine, JsonDescribesAnError) {
    write("program.ark", "fun main() @s32:\n    return missing\n");

    EXPECT_EQ(compile("program.ark --json 0"), 1);
    EXPECT_EQ(read("output"),
              R"({"severity":"error","code":"E3002","message":"The variable 'missing' was not found","labels":[)"
              R"({"text":"No variable with this name is visible here","path":"program.ark",)"
              R"("start":{"line":1,"column":11,"index":28},"end":{"line":1,"column":18,"index":35}}],)"
              R"("notes":[],"helps":[]})"
              "\n");
}

TEST_F(CommandLine, ReportsWrongArgumentsAsText) {
    for (const std::string arguments : { "--unknown", "--json --unknown" }) {
        EXPECT_EQ(compile(arguments), 1) << arguments;
        EXPECT_EQ(read("output"), "error: Unknown argument: --unknown\nUse --help to list all options\n") << arguments;
    }
}

TEST_F(CommandLine, JsonCanBeIndented) {
    for (const std::string arguments : { "--json 0 missing.ark", "missing.ark --json 0", "missing.ark --json=0" }) {
        EXPECT_EQ(compile(arguments), 1) << arguments;
        EXPECT_THAT(read("output"), StartsWith(R"({"severity":"error","code":"E0001",)")) << arguments;
    }

    for (const std::string arguments : { "--json missing.ark", "missing.ark --json", "--json 2 missing.ark" }) {
        EXPECT_EQ(compile(arguments), 1) << arguments;
        EXPECT_THAT(read("output"), StartsWith("{\n  \"severity\": \"error\",\n  \"code\": \"E0001\",\n")) << arguments;
    }
}

TEST_F(CommandLine, JsonPrintsNothingOnSuccess) {
    EXPECT_EQ(compile(EXAMPLE + " --json"), 0);
    EXPECT_THAT(read("output"), IsEmpty());
}

TEST_F(CommandLine, ReportsAMissingTemporaryDirectory) {
    std::filesystem::remove(_directory.path() / "temporary");

    EXPECT_EQ(compile(EXAMPLE), 1);
    EXPECT_THAT(read("output"), HasSubstr("E0002"));
}

TEST_F(CommandLine, CallsFunctionsOfC) {
    const auto program = (C_INTEROP / "c_functions.ark").string();

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("'{}' {} -lm --run", program, level)), 0) << read("output");
        EXPECT_EQ(read("output"), "Hi\n") << level;
    }
}

TEST_F(CommandLine, LinksWithAProgramInC) {
    const auto library = (C_INTEROP / "library.ark").string();
    const auto program = (C_INTEROP / "main.c").string();

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("'{}' {} --assemble-only --output library.o", library, level)), 0) << level;
        EXPECT_EQ(run(std::format("cc '{}' library.o -o program", program)), 0) << read("output");
        EXPECT_EQ(run("./program"), 0) << level;
    }
}

static std::vector<std::filesystem::path> collect_examples() {
    std::vector<std::filesystem::path> examples;
    for (const auto& entry : std::filesystem::recursive_directory_iterator(EXAMPLES)) {
        if (entry.is_regular_file() && entry.path().extension() == ".ark") {
            examples.push_back(entry.path());
        }
    }

    // The directory order is unspecified, thus sort the examples to keep the test order stable.
    std::ranges::sort(examples);
    return examples;
}

static std::string example_name(const testing::TestParamInfo<std::filesystem::path>& info) {
    return info.param.stem().string();
}

// Every example prints what the file next to it with the extension .out contains.
class Examples : public CommandLine, public testing::WithParamInterface<std::filesystem::path> { };

TEST_P(Examples, PrintTheirExpectedOutput) {
    const auto& program = GetParam();

    std::stringstream expected;
    expected << std::ifstream(std::filesystem::path(program).replace_extension(".out")).rdbuf();

    for (const std::string level : { "-O0", "-O1" }) {
        EXPECT_EQ(compile(std::format("'{}' {} --run", program.string(), level)), 0) << read("output");
        EXPECT_EQ(read("output"), expected.str()) << level;
    }
}

INSTANTIATE_TEST_SUITE_P(Programs, Examples, testing::ValuesIn(collect_examples()), example_name);

//==============================================================================
// BSD 3-Clause License
//
// Copyright (c) 2025, Timo Behrend
//
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// 1. Redistributions of source code must retain the above copyright notice, this
//    list of conditions and the following disclaimer.
//
// 2. Redistributions in binary form must reproduce the above copyright notice,
//    this list of conditions and the following disclaimer in the documentation
//    and/or other materials provided with the distribution.
//
// 3. Neither the name of the copyright holder nor the names of its
//    contributors may be used to endorse or promote products derived from
//    this software without specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
// IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
// DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
// FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
// DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
// SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
// CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
// OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
// OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//==============================================================================
