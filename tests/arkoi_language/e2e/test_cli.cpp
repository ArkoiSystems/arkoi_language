#include <filesystem>
#include <format>
#include <string>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "support/command_line.hpp"
#include "support/programs.hpp"

using testing::ElementsAre;
using testing::HasSubstr;
using testing::IsEmpty;
using testing::Not;
using testing::StartsWith;
using namespace arkoi;

static const std::string EXAMPLE = "example/hello_world/hello_world.ark";
static const std::string EMPTY_PROGRAM = test::function_returning("main", "0");

// Every test starts with the example of the documentation in its directory.
class CommandLine : public test::CommandLineTest {
protected:
    void SetUp() override {
        CommandLineTest::SetUp();
        write(EXAMPLE, EMPTY_PROGRAM);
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
    write("other.ark", test::function_returning("other", "0"));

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
    write("program.ark", test::function_returning("main", "missing"));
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
    write("program.ark", test::function_returning("main", "42"));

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
    write("second/program.ark", test::function_returning("other", "0"));

    EXPECT_EQ(compile("first/program.ark second/program.ark --assemble-only"), 0);
    EXPECT_THAT(created_files(), ElementsAre("first/program.o", "second/program.o"));
}

TEST_F(CommandLine, LinksSeveralInputs) {
    write("main.ark", test::function_returning("main", "5"));
    write("other.ark", test::function_returning("other", "0"));

    EXPECT_EQ(compile("main.ark other.ark --run"), 5);
    EXPECT_EQ(compile("other.ark main.ark --run"), 5);
}

TEST_F(CommandLine, OnlyGeneratesAStartWithoutLibc) {
    write("other.ark", test::function_returning("other", "0"));

    EXPECT_EQ(compile(EXAMPLE + " other.ark --compile-only"), 0);
    EXPECT_THAT(read("example/hello_world/hello_world.s"), Not(HasSubstr("_start")));

    EXPECT_EQ(compile(EXAMPLE + " other.ark --compile-only --no-libc"), 0);
    EXPECT_THAT(read("example/hello_world/hello_world.s"), HasSubstr("_start:"));
    EXPECT_THAT(read("other.s"), Not(HasSubstr("_start")));
}

TEST_F(CommandLine, RunsWithoutLibc) {
    write("main.ark", test::function_returning("main", "5"));
    write("other.ark", test::function_returning("other", "0"));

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
    write("first.ark", test::function_returning("first", "0"));
    write("second.ark", test::function_returning("second", "0"));

    EXPECT_EQ(compile("first.ark second.ark"), 1);
    EXPECT_THAT(read("output"), HasSubstr("E0008"));

    write("first.ark", EMPTY_PROGRAM);
    write("second.ark", EMPTY_PROGRAM);

    EXPECT_EQ(compile("first.ark second.ark"), 1);
    EXPECT_THAT(read("output"), HasSubstr("multiple definition of `main'"));
}

TEST_F(CommandLine, AcceptsSpecialCharactersInPaths) {
    write("a 'b' \"c\" $(touch marker).ark", test::function_returning("main", "5"));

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
    write("program.ark", test::function_returning("main", "missing"));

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
