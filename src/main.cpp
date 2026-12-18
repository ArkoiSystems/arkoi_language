#include <cstdlib>
#include <exception>
#include <filesystem>
#include <fstream>
#include <functional>
#include <iostream>
#include <string>
#include <vector>

#include "argparse/argparse.hpp"

#include "pretty_diagnostics/renderers/text_renderer.hpp"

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
    bool emit_asm = false;
    bool emit_il = false;
};

enum class PipelineMode {
    CompileOnly,
    AssembleOnly,
    LinkOnly,
    Run,
    Full
};

// Exit codes of the compiler itself. If the compiled program is executed, its own exit code is returned instead.
static constexpr int EXIT_REPORTED_ERROR = 1;
static constexpr int EXIT_INTERNAL_ERROR = 2;

using Stage = std::function<int(PipelineContext&, pretty_diagnostics::DiagnosticSink&)>;

static int compile_stage(PipelineContext& context, pretty_diagnostics::DiagnosticSink& diagnostics) {
    for (const auto& file_unit : context.file_units) {
        const auto source = utils::read_source(file_unit.input_path, diagnostics);
        if (!source) { 
            return EXIT_REPORTED_ERROR;
        }

        std::ofstream il_file, cfg_file, asm_file;
        if (context.emit_il) il_file = utils::open_output(file_unit.il_path, diagnostics);
        if (context.emit_cfg) cfg_file = utils::open_output(file_unit.cfg_path, diagnostics);
        if (context.emit_asm) asm_file = utils::open_output(file_unit.asm_path, diagnostics);

        if (diagnostics.has_errors()) { 
            return EXIT_REPORTED_ERROR;
        }

        const auto compiled = utils::compile(
            source,
            context.emit_il ? &il_file : nullptr,
            context.emit_cfg ? &cfg_file : nullptr,
            context.emit_asm ? &asm_file : nullptr,
            context.opt_level,
            diagnostics
        );
        if (!compiled) return EXIT_REPORTED_ERROR;
    }

    return EXIT_SUCCESS;
}

static int assemble_stage(PipelineContext& context, pretty_diagnostics::DiagnosticSink& diagnostics) {
    for (const auto& file_unit : context.file_units) {
        auto obj_ostream = utils::open_output(file_unit.obj_path, diagnostics);
        if (!obj_ostream.is_open()) { 
            return EXIT_REPORTED_ERROR;
        }

        if (!utils::assemble(file_unit.asm_path, obj_ostream, diagnostics)) {
            return EXIT_REPORTED_ERROR;
        }
    }

    return EXIT_SUCCESS;
}

static int link_stage(PipelineContext& context, pretty_diagnostics::DiagnosticSink& diagnostics) {
    auto output_ostream = utils::open_output(context.output_path, diagnostics);
    if (!output_ostream.is_open()) { 
        return EXIT_REPORTED_ERROR;
    }

    std::vector<std::string> obj_paths;
    for (const auto& file_unit : context.file_units) {
        obj_paths.push_back(file_unit.obj_path);
    }

    return utils::link(obj_paths, output_ostream, diagnostics) ? EXIT_SUCCESS : EXIT_REPORTED_ERROR;
}

static int run_stage(PipelineContext& context, pretty_diagnostics::DiagnosticSink& diagnostics) {
    const auto result = utils::run_binary(context.output_path, diagnostics);
    std::filesystem::remove(context.output_path);
    return result;
}

static int run_pipeline(
    const std::vector<Stage>& pipeline, 
    PipelineContext& context,
     pretty_diagnostics::DiagnosticSink& diagnostics) {
    try {
        for (const auto& stage : pipeline) {
            const auto exit_code = stage(context, diagnostics);
            if (exit_code != EXIT_SUCCESS) return exit_code;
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

    argument_parser.add_description(
        "The Arkoi Compiler is a lightweight experimental compiler for the Arkoi\n"
        "Programming Language, designed to explore a mix of Python and C programming\n"
        "principles. It is primarily a learning and experimentation tool for testing\n"
        "new language features, compiler techniques, and language design concepts."
    );

    argument_parser.add_argument("-h", "--help")
                   .action([&](const auto&) {
                        std::cout << argument_parser.help().str();
                        std::exit(0);
                    })
                   .help("Shows the help message and exits")
                   .flag();
    argument_parser.add_argument("--version")
                   .action([&](const auto&) {
                        std::cout << PROJECT_VERSION << std::endl;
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
                   .help("Compile, assemble, link and run the program afterwards")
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

    argument_parser.add_group("Optimiozation control");
    argument_parser.add_argument("-O0")
                   .help("No optimizations are performed (default)")
                   .flag();
    argument_parser.add_argument("-O1")
                   .help("Most common optimization without compromising speed for size")
                   .flag();

    pretty_diagnostics::TextRenderer renderer;
    pretty_diagnostics::DiagnosticSink diagnostics(renderer);

    try {
        argument_parser.parse_args(argc, argv);
    } catch (const std::exception& error) {
        diagnostics.report(reports::InvalidArguments{ .reason = error.what() });
        return EXIT_REPORTED_ERROR;
    }

    if (!argument_parser.get<bool>("--verbose")) { 
        diagnostics.set_filter(utils::hide_progress);
    }

    std::vector<PipelineFileUnit> file_units;    
    for (const auto& input_path : argument_parser.get<std::vector<std::string>>("inputs")) {
        const auto base_path = std::filesystem::path(input_path).replace_extension();

        file_units.push_back({
            .input_path = input_path,
            .cfg_path = std::filesystem::path(base_path).replace_extension(".dot"),
            .asm_path = std::filesystem::path(base_path).replace_extension(".s"),
            .obj_path = std::filesystem::path(base_path).replace_extension(".o"),
            .il_path = std::filesystem::path(base_path).replace_extension(".il"),
        });
    }

    utils::OptimizationLevel opt_level;
    if (argument_parser.get<bool>("-O0")) {
        opt_level = utils::OptimizationLevel::None;
    } else if (argument_parser.get<bool>("-O1")) {
        opt_level = utils::OptimizationLevel::Common;
    } else {
        opt_level = utils::OptimizationLevel::None;
    }

    PipelineContext context {
        .file_units = file_units,
        .opt_level = opt_level,
        .output_path = argument_parser.get<std::string>("output"),
        .emit_cfg = argument_parser.get<bool>("--emit-cfg"),
        .emit_asm = argument_parser.get<bool>("--emit-asm"),
        .emit_il = argument_parser.get<bool>("--emit-il"),
    };

    PipelineMode mode;
    if(argument_parser.get<bool>("--compile-only")) {
        mode = PipelineMode::CompileOnly;
    } else if (argument_parser.get<bool>("--assemble-only")) {
        mode = PipelineMode::AssembleOnly;
    } else if (argument_parser.get<bool>("--link-only")) {
        mode = PipelineMode::LinkOnly;
    } else if (argument_parser.get<bool>("--run")) {
        mode = PipelineMode::Run;
    } else {
        mode = PipelineMode::Full;
    }

    std::vector<Stage> pipeline;
    switch (mode) {
        case PipelineMode::CompileOnly:
            pipeline = {compile_stage};
            break;
        case PipelineMode::AssembleOnly:
            pipeline = {compile_stage, assemble_stage};
            break;
        case PipelineMode::Full:
        case PipelineMode::LinkOnly:
            pipeline = {compile_stage, assemble_stage, link_stage};
            break;
        case PipelineMode::Run:
            pipeline = {compile_stage, assemble_stage, link_stage, run_stage};
            break;
    }

    return run_pipeline(pipeline, context, diagnostics);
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
