#pragma once

#include <exception>
#include <optional>
#include <string>

#include "pretty_diagnostics/annotations.hpp"
#include "pretty_diagnostics/report.hpp"
#include "pretty_diagnostics/sink.hpp"

namespace arkoi::utils {
/**
 * @brief Filter for a `pretty_diagnostics::DiagnosticSink` that ignores the progress of the compiler.
 *
 * @param report The report to check.
 *
 * @return The severity of the report, or std::nullopt to ignore it.
 */
[[nodiscard]] std::optional<pretty_diagnostics::Severity> hide_progress(const pretty_diagnostics::Report& report);

/**
 * @brief Base class of all errors that are thrown by the compiler.
 *
 * Stores the report that describes the error, so it can be passed to the `DiagnosticSink` wherever it's caught.
 */
class ReportError : public std::exception {
public:
    /**
     * @brief Constructs a `ReportError`.
     *
     * @param report The report that describes the error.
     */
    explicit ReportError(pretty_diagnostics::Report report);

    /**
     * @brief Returns the report that describes the error.
     *
     * @return A reference to the report, const-qualified when this object is const.
     */
    [[nodiscard]] auto& report(this auto& self) { return self._report; }

    /**
     * @brief Returns the message and the notes of the report.
     *
     * @return The text, which is valid as long as this object exists.
     */
    [[nodiscard]] const char* what() const noexcept override { return _what.c_str(); }

private:
    pretty_diagnostics::Report _report;
    std::string _what;
};

/**
 * @brief Base class of all mistakes in the compiled program.
 *
 * Thrown to unwind a stage, which catches it to continue at the next place that makes sense.
 */
class SourceError : public ReportError {
public:
    using ReportError::ReportError;
};

/**
 * @brief A mistake in the compiled program that is described by an annotated struct.
 *
 * @tparam Type The struct from `arkoi::reports`, which also allows to catch only this mistake.
 */
template <pretty_diagnostics::AnnotatedReport Type>
class Error final : public SourceError {
public:
    /**
     * @brief Constructs an `Error`.
     *
     * Not explicit, so a function that returns an `Error` can return the struct itself.
     *
     * @param values The struct with the values of the report.
     */
    Error(const Type& values) :
        SourceError(pretty_diagnostics::create_report(values)) { }
};

/**
 * @brief A bug in the compiler, which no input should ever be able to cause.
 *
 * Mistakes in the compiled program or the command line must be reported as normal errors instead.
 */
class InternalError final : public ReportError {
public:
    /**
     * @brief Constructs an `InternalError`.
     *
     * @param message What went wrong.
     * @param note Optional details.
     */
    explicit InternalError(const std::string& message, const std::optional<std::string>& note = std::nullopt);
};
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
