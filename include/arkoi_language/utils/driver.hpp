#pragma once

#include <cstdint>
#include <filesystem>
#include <fstream>
#include <memory>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/utils/diagnostics.hpp"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

namespace arkoi::utils {

/** @brief The optimizations that are performed when compiling a source. */
enum class OptimizationLevel {
    None,
    Common,
};

/** @brief What starts the program and calls `main`. */
enum class Runtime {
    Libc, ///< The start code of libc, which `cc` adds and which also makes libc available.
    None, ///< A start that the compiler generates, which exits with a system call, so the program runs without libc.
};

/** @brief How `compile()` compiles a source, and which texts it produces, where everything else is skipped. */
struct CompileOptions final {
    OptimizationLevel opt_level; ///< The optimizations to perform.
    Runtime runtime;             ///< What starts the program, where `Runtime::None` adds a start to the one of `main`.

    bool emit_assembly; ///< Whether the assembly is generated.
    bool emit_cfg;      ///< Whether the control flow graph is written, as `--emit-cfg` does.
    bool emit_il;       ///< Whether the intermediate language is written, as `--emit-il` does.
};

/** @brief How `link()` links the object files to an executable. */
struct LinkOptions final {
    std::vector<std::string> libraries; ///< The libraries that are linked as well, as `cc` names them (e.g. "m").
    Runtime runtime;                    ///< What starts the program, where `Runtime::None` links without libc.
};

/** @brief The texts of a compiled source, and what the following stages have to know about it. */
struct CompileResult final {
    std::optional<std::string> assembly; ///< The assembly, if it was requested.
    std::optional<std::string> cfg;      ///< The control flow graph after the optimizations, if it was requested.
    std::optional<std::string> il;       ///< The intermediate language after the optimizations, if it was requested.
    bool has_main{ };                    ///< Whether the source defines `main`.
};

/** @brief A directory for files that are only needed for a short time, which is removed with the object. */
class TemporaryDirectory final {
public:
    /**
     * @brief Creates an empty directory with a random name in the temporary directory of the system.
     *
     * @throws Error If the directory can't be created.
     */
    TemporaryDirectory();

    /** @brief Removes the directory with all files inside. */
    ~TemporaryDirectory();

    TemporaryDirectory(const TemporaryDirectory&) = delete;
    TemporaryDirectory& operator=(const TemporaryDirectory&) = delete;

    TemporaryDirectory(TemporaryDirectory&&) = delete;
    TemporaryDirectory& operator=(TemporaryDirectory&&) = delete;

    /** @brief Returns the path of the directory. */
    [[nodiscard]] auto& path(this auto& self) { return self._path; }

private:
    std::filesystem::path _path;
};

/**
 * @brief Reads a source file.
 *
 * @param path The path of the file.
 * @param diagnostics Receives an error if the file can't be read.
 * @return The source, or nullptr if the file can't be read.
 */
[[nodiscard]] std::shared_ptr<pretty_diagnostics::Source> read_source(const std::filesystem::path& path,
                                                                      pretty_diagnostics::DiagnosticSink& diagnostics);

/**
 * @brief Opens a file for writing.
 *
 * @param path The path of the file, which is created or overwritten.
 * @param diagnostics Receives an error if the file can't be written.
 * @return The stream, which isn't open if the file can't be written.
 */
[[nodiscard]] std::ofstream open_output(const std::filesystem::path& path,
                                        pretty_diagnostics::DiagnosticSink& diagnostics);

/**
 * @brief Writes a file.
 *
 * @param path The path of the file, which is created or overwritten.
 * @param contents The new contents of the file.
 * @param diagnostics Receives an error if the file can't be written.
 * @return True if the file was written.
 */
[[nodiscard]] bool write_output(const std::filesystem::path& path,
                                std::string_view contents,
                                pretty_diagnostics::DiagnosticSink& diagnostics);

/**
 * @brief Runs the stages from the scanner up to the type resolver.
 *
 * The parser also runs if the scanner has reported an error. After that, the first stage that reports one is the last
 * to run.
 *
 * @param source The source to analyze.
 * @param diagnostics Receives the progress and everything that is wrong with the source.
 * @return The program with all names and types resolved, or std::nullopt if an error was reported.
 */
[[nodiscard]] std::optional<ast::Program> analyze(const std::shared_ptr<pretty_diagnostics::Source>& source,
                                                  pretty_diagnostics::DiagnosticSink& diagnostics);

/**
 * @brief Compiles a source to assembly.
 *
 * @param source The source to compile.
 * @param options How to compile the source, and which texts to produce. Without any, the source is only checked for
 * errors up to the IL.
 * @param diagnostics Receives the progress and everything that is wrong with the source.
 * @return The requested texts, or std::nullopt if an error was reported.
 */
[[nodiscard]] std::optional<CompileResult> compile(const std::shared_ptr<pretty_diagnostics::Source>& source,
                                                   const CompileOptions& options,
                                                   pretty_diagnostics::DiagnosticSink& diagnostics);

/**
 * @brief Assembles a file that was generated by the compiler.
 *
 * @param input_path The path of the assembly file.
 * @param output_path The path of the object file, which is created or overwritten.
 * @param diagnostics Receives an error if the assembler is missing or the output can't be written.
 * @return True if the file was assembled.
 * @throws InternalError If the assembler rejects the file, as the compiler must only generate valid assembly.
 */
[[nodiscard]] bool assemble(const std::filesystem::path& input_path,
                            const std::filesystem::path& output_path,
                            pretty_diagnostics::DiagnosticSink& diagnostics);

/**
 * @brief Links object files to an executable.
 *
 * @param object_paths The paths of the object files.
 * @param output_path The path of the executable, which is created or overwritten.
 * @param options The libraries to link, and what starts the program.
 * @param diagnostics Receives an error if the linker fails or is missing, or if the output can't be written.
 * @return True if the files were linked.
 */
[[nodiscard]] bool link(const std::vector<std::filesystem::path>& object_paths,
                        const std::filesystem::path& output_path,
                        const LinkOptions& options,
                        pretty_diagnostics::DiagnosticSink& diagnostics);

/** @brief The exit code of a program that can't be started, as a shell uses it. */
static constexpr int32_t EXIT_COMMAND_NOT_FOUND = 127;

/** @brief What a shell adds to the signal that terminated a program, to get its exit code. */
static constexpr int32_t EXIT_SIGNAL_OFFSET = 128;

/**
 * @brief Runs a program and waits until it has exited.
 *
 * Like in a shell, the result is `EXIT_COMMAND_NOT_FOUND` if the program can't be started, and `EXIT_SIGNAL_OFFSET`
 * plus the signal if it was terminated by one.
 *
 * @param path The path of the program, which must be executable.
 * @param diagnostics Receives an error if the program can't be started or is terminated by a signal.
 * @return The exit code of the program.
 * @throws InternalError If the program can't be waited for.
 */
[[nodiscard]] int32_t run_binary(const std::filesystem::path& path, pretty_diagnostics::DiagnosticSink& diagnostics);
} // namespace arkoi::utils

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
