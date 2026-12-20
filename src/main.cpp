#include <cstdlib>
#include <exception>
#include <filesystem>
#include <fstream>
#include <functional>
#include <iostream>
#include <string>
#include <utility>
#include <vector>

#include "argparse/argparse.hpp"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/driver.hpp"
#include "arkoi_language/utils/reports.hpp"

using namespace arkoi;

struct PipelineFileUnit {
    std::filesystem::path input_path;
    std::filesystem::path cfg_path;
    std::filesystem::path asm_path;
    std::filesystem::path obj_path;
    std::filesystem::path il_path;
};

struct PipelineContext {
    std::vector<PipelineFileUnit> file_units;
    utils::OptimizationLevel opt_level;
    std::filesystem::path output_path;

    bool emit_cfg = false;
    bool emit_il = false;
};

enum class PipelineMode {
    CompileOnly,
    AssembleOnly,
    LinkOnly,
    Run,
    Full,
};

// Exit codes of the compiler itself. If the compiled program is executed, its own exit code is returned instead.
static constexpr int EXIT_REPORTED_ERROR = 1;
static constexpr int EXIT_INTERNAL_ERROR = 2;

using Stage = std::function<int(PipelineContext&, pretty_diagnostics::DiagnosticSink&)>;

static int compile_stage(const PipelineContext& context, pretty_diagnostics::DiagnosticSink& diagnostics) {
    for (const auto& file_unit : context.file_units) {
        const auto source = utils::read_source(file_unit.input_path, diagnostics);
        if (!source) {
            return EXIT_REPORTED_ERROR;
        }

        std::ofstream il_file;
        if (context.emit_il) {
            il_file = utils::open_output(file_unit.il_path, diagnostics);
        }

        std::ofstream cfg_file;
        if (context.emit_cfg) {
            cfg_file = utils::open_output(file_unit.cfg_path, diagnostics);
        }

        auto asm_file = utils::open_output(file_unit.asm_path, diagnostics);
        if (diagnostics.has_errors()) {
            return EXIT_REPORTED_ERROR;
        }

        const auto compiled = utils::compile(source,
                                             context.emit_il ? &il_file : nullptr,
                                             context.emit_cfg ? &cfg_file : nullptr,
                                             &asm_file,
                                             context.opt_level,
                                             diagnostics);
        if (!compiled) {
            return EXIT_REPORTED_ERROR;
        }
    }

    return EXIT_SUCCESS;
}

static int assemble_stage(const PipelineContext& context, pretty_diagnostics::DiagnosticSink& diagnostics) {
    for (const auto& file_unit : context.file_units) {
        if (!utils::assemble(file_unit.asm_path, file_unit.obj_path, diagnostics)) {
            return EXIT_REPORTED_ERROR;
        }
    }

    return EXIT_SUCCESS;
}

static int link_stage(const PipelineContext& context, pretty_diagnostics::DiagnosticSink& diagnostics) {
    std::vector<std::filesystem::path> obj_paths;
    obj_paths.reserve(context.file_units.size());

    for (const auto& file_unit : context.file_units) {
        obj_paths.push_back(file_unit.obj_path);
    }

    return utils::link(obj_paths, context.output_path, diagnostics) ? EXIT_SUCCESS : EXIT_REPORTED_ERROR;
}

static int run_stage(const PipelineContext& context, pretty_diagnostics::DiagnosticSink& diagnostics) {
    return utils::run_binary(context.output_path, diagnostics);
}

static PipelineMode select_mode(const argparse::ArgumentParser& arguments) {
    if (arguments.get<bool>("--compile-only")) {
        return PipelineMode::CompileOnly;
    }

    if (arguments.get<bool>("--assemble-only")) {
        return PipelineMode::AssembleOnly;
    }

    if (arguments.get<bool>("--link-only")) {
        return PipelineMode::LinkOnly;
    }

    if (arguments.get<bool>("--run")) {
        return PipelineMode::Run;
    }

    return PipelineMode::Full;
}

static std::vector<Stage> select_stages(const PipelineMode mode) {
    switch (mode) {
        case PipelineMode::CompileOnly: return { compile_stage };
        case PipelineMode::AssembleOnly: return { compile_stage, assemble_stage };
        case PipelineMode::Full:
        case PipelineMode::LinkOnly: return { compile_stage, assemble_stage, link_stage };
        case PipelineMode::Run: return { compile_stage, assemble_stage, link_stage, run_stage };
    }

    std::unreachable();
}

static PipelineContext create_context(const argparse::ArgumentParser& arguments,
                                      const PipelineMode mode,
                                      const std::filesystem::path& temporary_path) {
    const auto keep_asm = arguments.get<bool>("--emit-asm") || mode == PipelineMode::CompileOnly;
    const auto keep_output = arguments.is_used("--output") || mode != PipelineMode::Run;
    const auto keep_obj = mode == PipelineMode::AssembleOnly;

    std::vector<PipelineFileUnit> file_units;
    for (const std::filesystem::path input_path : arguments.get<std::vector<std::string>>("inputs")) {
        // Different inputs can have the same name, thus the temporary files are numbered.
        const auto temporary_file = temporary_path / std::to_string(file_units.size());

        file_units.push_back({
            .input_path = input_path,
            .cfg_path = std::filesystem::path(input_path).replace_extension(".dot"),
            .asm_path = std::filesystem::path(keep_asm ? input_path : temporary_file).replace_extension(".s"),
            .obj_path = std::filesystem::path(keep_obj ? input_path : temporary_file).replace_extension(".o"),
            .il_path = std::filesystem::path(input_path).replace_extension(".il"),
        });
    }

    const std::filesystem::path output_path = arguments.get<std::string>("--output");
    const auto optimize = arguments.get<bool>("-O1") && !arguments.get<bool>("-O0");

    return {
        .file_units = file_units,
        .opt_level = optimize ? utils::OptimizationLevel::Common : utils::OptimizationLevel::None,
        .output_path = keep_output ? output_path : temporary_path / output_path,
        .emit_cfg = arguments.get<bool>("--emit-cfg"),
        .emit_il = arguments.get<bool>("--emit-il"),
    };
}

static int run_pipeline(const argparse::ArgumentParser& arguments, pretty_diagnostics::DiagnosticSink& diagnostics) {
    const auto mode = select_mode(arguments);

    try {
        const utils::TemporaryDirectory temporary_directory;
        auto context = create_context(arguments, mode, temporary_directory.path());

        for (const auto& stage : select_stages(mode)) {
            const auto exit_code = stage(context, diagnostics);
            if (exit_code != EXIT_SUCCESS) {
                return exit_code;
            }
        }

        return EXIT_SUCCESS;
    } catch (const utils::ReportError& error) {
        diagnostics.report(error.report());

        const auto is_bug = error.report().severity() == pretty_diagnostics::Severity::Bug;
        return is_bug ? EXIT_INTERNAL_ERROR : EXIT_REPORTED_ERROR;
    } catch (const std::exception& error) {
        diagnostics.report(reports::CompilerBug{
            .message = "An unexpected exception was thrown",
            .details = error.what(),
        });

        return EXIT_INTERNAL_ERROR;
    }
}

int main(const int argc, const char* argv[]) {
    argparse::ArgumentParser argument_parser(PROJECT_NAME, PROJECT_VERSION, argparse::default_arguments::none);

    argument_parser.add_description("The Arkoi Compiler is a lightweight experimental compiler for the Arkoi\n"
                                    "Programming Language, designed to explore a mix of Python and C programming\n"
                                    "principles. It is primarily a learning and experimentation tool for testing\n"
                                    "new language features, compiler techniques, and language design concepts.");

    argument_parser.add_argument("-h", "--help")
        .action([&](const auto&) {
            std::cout << argument_parser.help().str();
            std::exit(0);
        })
        .help("Shows the help message and exits")
        .flag();
    argument_parser.add_argument("--version")
        .action([&](const auto&) {
            std::cout << PROJECT_VERSION << '\n';
            std::exit(0);
        })
        .help("Prints version information and exits")
        .flag();

    argument_parser.add_group("Input and output control");
    argument_parser.add_argument("inputs")
        .help("All input files that should be compiled\n\b")
        .nargs(argparse::nargs_pattern::at_least_one);
    argument_parser.add_argument("--output", "-o")
        .help("The output file name of the compiled files\n\b")
        .default_value("a.out");
    argument_parser.add_argument("--verbose", "-v")
        .help("Print (on the standard error output) the commands executed to run the stages of compilation")
        .flag();

    argument_parser.add_group("Compilation modes");
    argument_parser.add_argument("--compile-only", "-c")
        .help("Only compile but do not assemble.\nFor each source an assembly file \".s\" is generated")
        .flag();
    argument_parser.add_argument("--assemble-only", "-a")
        .help("Only compile and assemble, but do not link.\nFor each source an object file \".o\" is generated")
        .flag();
    argument_parser.add_argument("--link-only", "-l")
        .help("Only compile, assemble and link, but do not run the program afterwards")
        .flag();
    argument_parser.add_argument("--run", "-r")
        .help("Compile, assemble, link and run the program afterwards.\nThe program is only kept if it's named with "
              "\"--output\"")
        .flag();

    argument_parser.add_group("Output control of compilation stages");
    argument_parser.add_argument("--emit-asm")
        .help("Emits the assembly code of each source to a file ending in \".s\"")
        .flag();

    argument_parser.add_argument("--emit-cfg")
        .help("Emits the Control-Flow-Graph of each source to a file ending in \".dot\"")
        .flag();

    argument_parser.add_argument("--emit-il")
        .help("Emits the Intermediate Language of each source to a file ending in \".il\"")
        .flag();

    argument_parser.add_group("Optimization control");
    argument_parser.add_argument("-O0").help("No optimizations are performed (default)").flag();
    argument_parser.add_argument("-O1").help("Most common optimization without compromising speed for size").flag();

    pretty_diagnostics::TextRenderer renderer;
    pretty_diagnostics::DiagnosticSink diagnostics(renderer);

    try {
        argument_parser.parse_args(argc, argv);
    } catch (const std::exception& error) {
        diagnostics.report(reports::InvalidArguments{
            .reason = error.what(),
        });
        return EXIT_REPORTED_ERROR;
    }

    if (!argument_parser.get<bool>("--verbose")) {
        diagnostics.set_filter(utils::hide_progress);
    }

    return run_pipeline(argument_parser, diagnostics);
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
