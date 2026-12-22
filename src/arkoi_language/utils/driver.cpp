#include "arkoi_language/utils/driver.hpp"

#include <array>
#include <cerrno>
#include <cstdio>
#include <cstring>
#include <format>
#include <optional>
#include <print>
#include <random>
#include <spawn.h>
#include <string_view>
#include <sys/wait.h>
#include <unistd.h>
#include <unordered_map>

#include "arkoi_language/front/parser.hpp"
#include "arkoi_language/front/scanner.hpp"
#include "arkoi_language/il/cfg_printer.hpp"
#include "arkoi_language/il/generator.hpp"
#include "arkoi_language/il/il_printer.hpp"
#include "arkoi_language/il/ssa.hpp"
#include "arkoi_language/il/verifier.hpp"
#include "arkoi_language/opt/constant_folding.hpp"
#include "arkoi_language/opt/constant_propagation.hpp"
#include "arkoi_language/opt/copy_propagation.hpp"
#include "arkoi_language/opt/dead_code_elimination.hpp"
#include "arkoi_language/opt/pass.hpp"
#include "arkoi_language/opt/return_checker.hpp"
#include "arkoi_language/opt/simplify_cfg.hpp"
#include "arkoi_language/sem/name_resolver.hpp"
#include "arkoi_language/sem/type_resolver.hpp"
#include "arkoi_language/utils/reports.hpp"
#include "arkoi_language/x86_64/generator.hpp"

using namespace pretty_diagnostics;
using namespace arkoi::utils;
using namespace arkoi;

// Exit codes of a shell, which are also used if a program couldn't be started or was terminated by a signal.
static constexpr int32_t EXIT_COMMAND_NOT_FOUND = 127;
static constexpr int32_t EXIT_SIGNAL_OFFSET = 128;

// Long enough that two compilers never choose the same name for their temporary directory.
static constexpr size_t RANDOM_NAME_LENGTH = 12;

struct ToolResult {
    std::string output;
    int32_t exit_code;
};

static std::optional<ToolResult> run_tool(const std::string_view name,
                                          const std::string_view stage,
                                          const std::string& arguments,
                                          DiagnosticSink& diagnostics) {
    const auto command = std::format("{} {}", name, arguments);
    diagnostics.report(reports::Progress{
        .stage = stage,
        .details = command,
    });

    auto* pipe = popen((command + " 2>&1").c_str(), "r");
    if (!pipe) {
        throw InternalError("A command can't be started", command);
    }

    std::string output;
    std::array<char, BUFSIZ> buffer{ };
    while (const auto count = fread(buffer.data(), sizeof(char), buffer.size(), pipe)) {
        output.append(buffer.data(), count);
    }

    const auto status = pclose(pipe);
    const auto exit_code = WIFEXITED(status) ? WEXITSTATUS(status) : EXIT_SIGNAL_OFFSET + WTERMSIG(status);
    if (exit_code == EXIT_COMMAND_NOT_FOUND) {
        diagnostics.report(reports::MissingTool{
            .name = name,
        });
        return std::nullopt;
    }

    return ToolResult{
        .output = output,
        .exit_code = exit_code,
    };
}

static std::string quote_argument(const std::string& argument) {
    std::string quoted = "'";

    for (const auto current : argument) {
        if (current == '\'') {
            quoted += "'\\''";
        } else {
            quoted += current;
        }
    }

    return quoted + "'";
}

static std::string random_hex(size_t length) {
    static std::mt19937_64 rng{ std::random_device{ }() };
    static constexpr std::string_view HEX_CHARACTERS = "0123456789abcdef";
    static std::uniform_int_distribution<size_t> dist(0, HEX_CHARACTERS.size() - 1);

    std::string result;
    result.reserve(length);

    while (length--) {
        result += HEX_CHARACTERS[dist(rng)];
    }
    return result;
}

TemporaryDirectory::TemporaryDirectory() {
    try {
        _path = std::filesystem::temp_directory_path() / ("arkoi_" + random_hex(RANDOM_NAME_LENGTH));
        std::filesystem::create_directory(_path);
    } catch (const std::filesystem::filesystem_error& error) {
        throw Error(reports::UnwritableFile{
            .path = error.path1().string(),
        });
    }
}

TemporaryDirectory::~TemporaryDirectory() {
    // A destructor must not throw, and a file that is left behind isn't a problem for the user.
    std::error_code error;
    std::filesystem::remove_all(_path, error);
}

std::shared_ptr<Source> utils::read_source(const std::filesystem::path& path, DiagnosticSink& diagnostics) {
    // Without the error code, this would throw if the path can't be checked (e.g. if the name is too long).
    std::error_code error;
    const auto status = std::filesystem::status(path, error);

    if (!std::filesystem::is_directory(status) && std::ifstream(path).is_open()) {
        return load_source(path);
    }

    if (status.type() == std::filesystem::file_type::not_found) {
        diagnostics.report(reports::MissingFile{
            .path = path.string(),
        });
    } else {
        diagnostics.report(reports::UnreadableFile{
            .path = path.string(),
        });
    }

    return nullptr;
}

std::ofstream utils::open_output(const std::filesystem::path& path, DiagnosticSink& diagnostics) {
    std::ofstream output(path, std::ios::binary);
    if (!output.is_open()) {
        diagnostics.report(reports::UnwritableFile{
            .path = path.string(),
        });
    }

    return output;
}

bool utils::write_output(const std::filesystem::path& path,
                         const std::string_view contents,
                         DiagnosticSink& diagnostics) {
    auto output = open_output(path, diagnostics);
    if (!output.is_open()) {
        return false;
    }

    std::print(output, "{}", contents);
    return true;
}

std::optional<ast::Program> utils::analyze(const std::shared_ptr<Source>& source, DiagnosticSink& diagnostics) {
    const auto path = source->path();

    diagnostics.report(reports::Progress{
        .stage = "scanning",
        .details = path,
    });

    front::Scanner scanner(source, diagnostics);
    auto tokens = scanner.tokenize();

    diagnostics.report(reports::Progress{
        .stage = "parsing",
        .details = path,
    });

    front::Parser parser(source, std::move(tokens), diagnostics);
    auto program = parser.parse_program();
    if (diagnostics.has_errors()) {
        return std::nullopt;
    }

    diagnostics.report(reports::Progress{
        .stage = "name resolution",
        .details = path,
    });

    auto name_resolver = sem::NameResolver(diagnostics);
    name_resolver.visit(program);
    if (diagnostics.has_errors()) {
        return std::nullopt;
    }

    diagnostics.report(reports::Progress{
        .stage = "type resolution",
        .details = path,
    });

    auto type_resolver = sem::TypeResolver(diagnostics);
    type_resolver.visit(program);
    if (diagnostics.has_errors()) {
        return std::nullopt;
    }

    return program;
}

std::optional<utils::CompileResult> utils::compile(const std::shared_ptr<Source>& source,
                                                   std::ostream* il_ostream,
                                                   std::ostream* cfg_ostream,
                                                   std::ostream* asm_ostream,
                                                   const OptimizationLevel opt_level,
                                                   DiagnosticSink& diagnostics) {
    auto program = analyze(source, diagnostics);
    if (!program) {
        return std::nullopt;
    }

    const auto path = source->path();

    diagnostics.report(reports::Progress{
        .stage = "IL generation",
        .details = path,
    });

    auto il_generator = il::Generator();
    il_generator.visit(*program);

    auto module = il_generator.module();
    il::verify_module(module, "the IL generation");

    diagnostics.report(reports::Progress{
        .stage = "SSA promotion",
        .details = path,
    });

    for (auto& function : module) {
        auto ssa_promoter = il::SSAPromoter(function);
        ssa_promoter.promote();
    }

    il::verify_module(module, "the SSA promotion");

    diagnostics.report(reports::Progress{
        .stage = "control flow check",
        .details = path,
    });

    opt::PassManager checks;
    checks.add<opt::ConstantPropagation>();
    checks.add<opt::SimplifyCFG>();
    checks.add<opt::ReturnChecker>(diagnostics);
    checks.run(module);
    if (diagnostics.has_errors()) {
        return std::nullopt;
    }

    if (opt_level == OptimizationLevel::Common) {
        diagnostics.report(reports::Progress{
            .stage = "optimization",
            .details = path,
        });

        opt::PassManager optimizations;
        optimizations.add<opt::ConstantFolding>();
        optimizations.add<opt::ConstantPropagation>();
        optimizations.add<opt::CopyPropagation>();
        optimizations.add<opt::DeadCodeElimination>();
        optimizations.add<opt::SimplifyCFG>();
        optimizations.run(module);
    }

    if (il_ostream) {
        diagnostics.report(reports::Progress{
            .stage = "IL printing",
            .details = path,
        });

        auto il_printer = il::ILPrinter(*il_ostream);
        il_printer.visit(module);
    }

    if (cfg_ostream) {
        diagnostics.report(reports::Progress{
            .stage = "CFG printing",
            .details = path,
        });

        auto cfg_printer = il::CFGPrinter(*cfg_ostream);
        cfg_printer.visit(module);
    }

    diagnostics.report(reports::Progress{
        .stage = "phi lowering",
        .details = path,
    });

    for (auto& function : module) {
        const auto phi_lowerer = il::PhiLowerer(function);
        phi_lowerer.lower();
    }

    std::unordered_map<il::Function*, x86_64::Resolver> resolvers;
    for (auto& function : module) {
        const auto details = std::format("{}, function '{}'", path, function.name());

        diagnostics.report(reports::Progress{
            .stage = "register allocation",
            .details = details,
        });

        auto allocator = x86_64::RegisterAllocator(function);
        allocator.run();

        diagnostics.report(reports::Progress{
            .stage = "operand resolution",
            .details = details,
        });

        auto resolver = x86_64::Resolver(function);
        resolver.run(allocator.assigned());

        resolvers.emplace(&function, std::move(resolver));
    }

    if (asm_ostream) {
        diagnostics.report(reports::Progress{
            .stage = "assembly generation",
            .details = path,
        });

        auto asm_generator = x86_64::Generator(source, module, resolvers);
        asm_generator.run();

        std::print(*asm_ostream, "{}", asm_generator.output().str());
    }

    return CompileResult{
        .has_main = module.main().has_value(),
    };
}

bool utils::assemble(const std::filesystem::path& input_path,
                     const std::filesystem::path& output_path,
                     DiagnosticSink& diagnostics) {
    if (!open_output(output_path, diagnostics).is_open()) {
        return false;
    }

    const auto arguments = std::format("-o {} {}", quote_argument(output_path), quote_argument(input_path));

    const auto result = run_tool("as", "assembling", arguments, diagnostics);
    if (!result) {
        return false;
    }

    if (result->exit_code != 0) {
        throw InternalError("The generated assembly is invalid", result->output);
    }

    return true;
}

bool utils::link(const std::vector<std::filesystem::path>& object_paths,
                 const std::filesystem::path& output_path,
                 DiagnosticSink& diagnostics) {
    if (!open_output(output_path, diagnostics).is_open()) {
        return false;
    }

    auto arguments = "-o " + quote_argument(output_path);
    for (const auto& object_path : object_paths) {
        arguments += " " + quote_argument(object_path);
    }

    const auto result = run_tool("ld", "linking", arguments, diagnostics);
    if (!result) {
        return false;
    }

    if (result->exit_code != 0) {
        diagnostics.report(reports::LinkerFailed{
            .output = result->output,
        });
        return false;
    }

    return true;
}

int32_t utils::run_binary(const std::filesystem::path& path, DiagnosticSink& diagnostics) {
    auto program_name = path.string();

    diagnostics.report(reports::Progress{
        .stage = "running",
        .details = program_name,
    });

    const std::array<char*, 2> arguments{ program_name.data(), nullptr };

    pid_t pid = 0;
    if (const auto spawn_error = posix_spawn(&pid, path.c_str(), nullptr, nullptr, arguments.data(), environ)) {
        diagnostics.report(reports::StartFailed{
            .path = program_name,
            .reason = std::strerror(spawn_error),
        });
        return EXIT_COMMAND_NOT_FOUND;
    }

    int status = 0;
    if (waitpid(pid, &status, 0) == -1) {
        throw InternalError("The program can't be waited for", std::strerror(errno));
    }

    if (WIFSIGNALED(status)) {
        const auto signal = WTERMSIG(status);
        diagnostics.report(reports::TerminatedBySignal{
            .signal = signal,
            .name = strsignal(signal),
        });
        return EXIT_SIGNAL_OFFSET + signal;
    }

    const auto exit_code = WEXITSTATUS(status);

    diagnostics.report(reports::Progress{
        .stage = "running",
        .details = std::format("The program exited with code {}", exit_code),
    });

    return exit_code;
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
