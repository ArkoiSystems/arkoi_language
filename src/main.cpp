#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <exception>
#include <filesystem>
#include <memory>
#include <optional>
#include <print>
#include <span>
#include <string>
#include <string_view>
#include <system_error>
#include <vector>

#include "argparse/argparse.hpp"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/driver.hpp"
#include "arkoi_language/utils/reports.hpp"

using namespace pretty_diagnostics;
using namespace arkoi;

static constexpr std::string_view DEFAULT_EXECUTABLE_NAME = "a.out";
static constexpr std::string_view LIBRARY_OPTION = "-l";

enum class Stage {
    Compile,
    Assemble,
    Link,
    Run,
};

struct Options final {
    std::vector<std::string> input_paths;
    std::vector<std::string> libraries;
    std::optional<std::filesystem::path> output_path;
    utils::OptimizationLevel opt_level;
    utils::Runtime runtime;
    Stage last_stage;
    std::optional<size_t> json_indent;

    bool emit_asm;
    bool emit_cfg;
    bool emit_il;
    bool verbose;
};

struct FileUnit final {
    std::filesystem::path input_path;
    std::filesystem::path asm_path;
    std::filesystem::path obj_path;
    std::optional<std::filesystem::path> cfg_path;
    std::optional<std::filesystem::path> il_path;
};

static void add_arguments(argparse::ArgumentParser& parser) {
    parser.add_description("The Arkoi Compiler is a lightweight experimental compiler for the Arkoi\n"
                           "Programming Language, designed to explore a mix of Python and C programming\n"
                           "principles. It is primarily a learning and experimentation tool for testing\n"
                           "new language features, compiler techniques, and language design concepts.");

    parser.add_argument("-h", "--help")
        .action([&](const auto&) {
            std::print("{}", parser.help().str());
            std::exit(0);
        })
        .help("Shows the help message and exits")
        .flag();
    parser.add_argument("--version")
        .action([&](const auto&) {
            std::println("{}", PROJECT_VERSION);
            std::exit(0);
        })
        .help("Prints version information and exits")
        .flag();

    parser.add_group("Input and output control");
    parser.add_argument("inputs")
        .help("All input files that should be compiled\n\b")
        .nargs(argparse::nargs_pattern::at_least_one);
    parser.add_argument("--output", "-o")
        .help("The name of the executable, which is \"a.out\" by default.\nWith \"--compile-only\" or "
              "\"--assemble-only\" it's the name of the generated file instead");
    parser.add_argument("--verbose", "-v")
        .help("Print (on the standard error output) the commands executed to run the stages of compilation")
        .flag();
    parser.add_argument("--json")
        .help("Print (on the standard error output) every message as a JSON object.\nIt's indented by 2 spaces, unless "
              "another number is given (0 to 4), where 0 prints it on a single line")
        .implicit_value(std::string("2"))
        .nargs(argparse::nargs_pattern::optional)
        .choices(0, 1, 2, 3, 4);

    parser.add_group("Compilation modes");
    parser.add_argument("--compile-only", "-c")
        .help("Only compile but do not assemble.\nFor each source an assembly file \".s\" is generated")
        .flag();
    parser.add_argument("--assemble-only", "-a")
        .help("Only compile and assemble, but do not link.\nFor each source an object file \".o\" is generated")
        .flag();
    parser.add_argument("--run", "-r")
        .help("Compile, assemble, link and run the program afterwards.\nThe program is only kept if it's named with "
              "\"--output\"")
        .flag();
    parser.add_argument("--library", "-l")
        .help("Links a library, such as \"-lm\" for the mathematical functions of C.\nIt can be given several times")
        .append()
        .default_value(std::vector<std::string>{ });
    parser.add_argument("--no-libc")
        .help("Link without libc, where the compiler generates the start of the program.\nIt exits with the result of "
              "\"main\" through a system call")
        .flag();

    parser.add_group("Output control of compilation stages");
    parser.add_argument("--emit-asm").help("Emits the assembly code of each source to a file ending in \".s\"").flag();

    parser.add_argument("--emit-cfg")
        .help("Emits the Control-Flow-Graph of each source to a file ending in \".dot\"")
        .flag();

    parser.add_argument("--emit-il")
        .help("Emits the Intermediate Language of each source to a file ending in \".il\"")
        .flag();

    parser.add_group("Optimization control");
    parser.add_argument("-O0").help("No optimizations are performed (default)").flag();
    parser.add_argument("-O1").help("Most common optimization without compromising speed for size").flag();
}

static Stage select_last_stage(const argparse::ArgumentParser& parser) {
    if (parser.get<bool>("--compile-only")) {
        return Stage::Compile;
    }

    if (parser.get<bool>("--assemble-only")) {
        return Stage::Assemble;
    }

    if (parser.get<bool>("--run")) {
        return Stage::Run;
    }

    return Stage::Link;
}

static void print_argument_error(const std::string_view reason) {
    std::println(stderr, "error: {}\nUse --help to list all options", reason);
}

// Like in cc, a library can be attached to its option (e.g. "-lm"), which argparse would read as several flags.
static std::vector<std::string> split_libraries(const std::span<const char* const> arguments) {
    std::vector<std::string> result;
    for (const std::string_view argument : arguments) {
        if (argument.starts_with(LIBRARY_OPTION) && argument.size() > LIBRARY_OPTION.size()) {
            result.emplace_back(LIBRARY_OPTION);
            result.emplace_back(argument.substr(LIBRARY_OPTION.size()));
        } else {
            result.emplace_back(argument);
        }
    }

    return result;
}

static std::optional<Options> parse_options(const int argc, const char* const* argv) {
    argparse::ArgumentParser parser(EXECUTABLE_NAME, PROJECT_VERSION, argparse::default_arguments::none);
    add_arguments(parser);

    try {
        parser.parse_args(split_libraries(std::span(argv, static_cast<size_t>(argc))));
    } catch (const std::exception& error) {
        print_argument_error(error.what());
        return std::nullopt;
    }

    const auto last_stage = select_last_stage(parser);
    const auto input_paths = parser.get<std::vector<std::string>>("inputs");
    const auto output_path = parser.present("--output");

    if (output_path && last_stage < Stage::Link && input_paths.size() > 1) {
        print_argument_error("--output can only name a single file, but every input generates its own");
        return std::nullopt;
    }

    const auto json_indent =
        parser.present("--json").transform([](const std::string& indent) -> size_t { return std::stoul(indent); });

    const auto optimize = parser.get<bool>("-O1") && !parser.get<bool>("-O0");

    return Options{
        .input_paths = input_paths,
        .libraries = parser.get<std::vector<std::string>>("--library"),
        .output_path = output_path,
        .opt_level = optimize ? utils::OptimizationLevel::Common : utils::OptimizationLevel::None,
        .runtime = parser.get<bool>("--no-libc") ? utils::Runtime::None : utils::Runtime::Libc,
        .last_stage = last_stage,
        .json_indent = json_indent,
        .emit_asm = parser.get<bool>("--emit-asm"),
        .emit_cfg = parser.get<bool>("--emit-cfg"),
        .emit_il = parser.get<bool>("--emit-il"),
        .verbose = parser.get<bool>("--verbose"),
    };
}

static std::vector<FileUnit> create_file_units(const Options& options, const std::filesystem::path& temporary_path) {
    std::vector<FileUnit> file_units;
    for (const std::filesystem::path input_path : options.input_paths) {
        // Different inputs can have the same name, thus the temporary files are numbered.
        const auto temporary_file = temporary_path / std::format("{}", file_units.size());

        const auto select_path = [&](const Stage stage, const bool is_requested, const std::string_view extension) {
            const auto is_result = options.last_stage == stage;
            if (is_result && options.output_path) {
                return *options.output_path;
            }

            const auto keep = is_result || is_requested;
            return std::filesystem::path(keep ? input_path : temporary_file).replace_extension(extension);
        };

        FileUnit file_unit{
            .input_path = input_path,
            .asm_path = select_path(Stage::Compile, options.emit_asm, ".s"),
            .obj_path = select_path(Stage::Assemble, false, ".o"),
            .cfg_path = std::nullopt,
            .il_path = std::nullopt,
        };

        if (options.emit_cfg) {
            file_unit.cfg_path = std::filesystem::path(input_path).replace_extension(".dot");
        }

        if (options.emit_il) {
            file_unit.il_path = std::filesystem::path(input_path).replace_extension(".il");
        }

        file_units.push_back(file_unit);
    }

    return file_units;
}

static std::vector<std::filesystem::path> collect_output_paths(const Options& options,
                                                               const std::vector<FileUnit>& file_units,
                                                               const std::filesystem::path& executable_path) {
    std::vector<std::filesystem::path> output_paths;

    for (const auto& file_unit : file_units) {
        output_paths.push_back(file_unit.asm_path);
        output_paths.push_back(file_unit.obj_path);

        if (file_unit.cfg_path) {
            output_paths.push_back(*file_unit.cfg_path);
        }

        if (file_unit.il_path) {
            output_paths.push_back(*file_unit.il_path);
        }
    }

    if (options.last_stage >= Stage::Link) {
        output_paths.push_back(executable_path);
    }

    return output_paths;
}

static bool is_input(const std::filesystem::path& path, const Options& options) {
    return std::ranges::any_of(options.input_paths, [&](const auto& input_path) {
        // Without the error code, this would throw if one of the files doesn't exist.
        std::error_code error;
        return std::filesystem::equivalent(path, input_path, error);
    });
}

static std::optional<utils::CompileResult>
compile_file(const FileUnit& file_unit, const Options& options, DiagnosticSink& diagnostics) {
    const auto source = utils::read_source(file_unit.input_path, diagnostics);
    if (!source) {
        return std::nullopt;
    }

    const utils::CompileOptions compile_options{
        .opt_level = options.opt_level,
        .runtime = options.runtime,
        .emit_assembly = true,
        .emit_cfg = file_unit.cfg_path.has_value(),
        .emit_il = file_unit.il_path.has_value(),
    };

    // The files are only written if there are no errors, as they would otherwise replace the ones of the last success.
    auto result = utils::compile(source, compile_options, diagnostics);
    if (!result) {
        return std::nullopt;
    }

    if (file_unit.il_path && !utils::write_output(*file_unit.il_path, *result->il, diagnostics)) {
        return std::nullopt;
    }

    if (file_unit.cfg_path && !utils::write_output(*file_unit.cfg_path, *result->cfg, diagnostics)) {
        return std::nullopt;
    }

    if (!utils::write_output(file_unit.asm_path, *result->assembly, diagnostics)) {
        return std::nullopt;
    }

    return result;
}

static int run_pipeline(const Options& options, DiagnosticSink& diagnostics) {
    const utils::TemporaryDirectory temporary_directory;
    const auto file_units = create_file_units(options, temporary_directory.path());

    const auto default_directory = options.last_stage == Stage::Run ? temporary_directory.path() : "";
    const auto executable_path = options.output_path.value_or(default_directory / DEFAULT_EXECUTABLE_NAME);

    for (const auto& output_path : collect_output_paths(options, file_units, executable_path)) {
        if (is_input(output_path, options)) {
            diagnostics.report(reports::OverwrittenInput{
                .path = output_path.string(),
            });
            return EXIT_FAILURE;
        }
    }

    bool has_main = false;
    for (const auto& file_unit : file_units) {
        const auto result = compile_file(file_unit, options, diagnostics);
        if (!result) {
            return EXIT_FAILURE;
        }

        has_main |= result->has_main;
    }

    if (options.last_stage == Stage::Compile) {
        return EXIT_SUCCESS;
    }

    std::vector<std::filesystem::path> obj_paths;
    for (const auto& file_unit : file_units) {
        if (!utils::assemble(file_unit.asm_path, file_unit.obj_path, diagnostics)) {
            return EXIT_FAILURE;
        }

        obj_paths.push_back(file_unit.obj_path);
    }

    if (options.last_stage == Stage::Assemble) {
        return EXIT_SUCCESS;
    }

    if (!has_main) {
        diagnostics.report(reports::MissingMain{ });
        return EXIT_FAILURE;
    }

    const utils::LinkOptions link_options{
        .libraries = options.libraries,
        .runtime = options.runtime,
    };

    if (!utils::link(obj_paths, executable_path, link_options, diagnostics)) {
        return EXIT_FAILURE;
    }

    if (options.last_stage == Stage::Link) {
        return EXIT_SUCCESS;
    }

    return utils::run_binary(executable_path, diagnostics);
}

static std::unique_ptr<IReportRenderer> create_renderer(const Options& options) {
    if (options.json_indent) {
        return std::make_unique<JsonRenderer>(*options.json_indent);
    }

    return std::make_unique<TextRenderer>();
}

int main(const int argc, const char* argv[]) {
    const auto options = parse_options(argc, argv);
    if (!options) {
        return EXIT_FAILURE;
    }

    const auto renderer = create_renderer(*options);
    DiagnosticSink diagnostics(*renderer);

    if (!options->verbose) {
        diagnostics.set_filter(utils::hide_progress);
    }

    try {
        return run_pipeline(*options, diagnostics);
    } catch (const utils::ReportError& error) {
        diagnostics.report(error.report());
    } catch (const std::exception& error) {
        diagnostics.report(reports::CompilerBug{
            .message = "An unexpected exception was thrown",
            .details = error.what(),
        });
    }

    return EXIT_FAILURE;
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
