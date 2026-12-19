#pragma once

#include <string>
#include <vector>

#include "pretty_diagnostics/pretty_diagnostics.hpp"

/**
 * @brief Collects the reports of a `pretty_diagnostics::DiagnosticSink` instead of writing them.
 */
class ReportCollector final : public pretty_diagnostics::IReportRenderer {
public:
    /**
     * @brief Adds a report to the collection.
     *
     * @param report The report to add.
     */
    void render(const pretty_diagnostics::Report& report, std::ostream&) override { _reports.push_back(report); }

    /**
     * @brief Returns the collected reports.
     *
     * @return The reports in the order in which they were reported.
     */
    [[nodiscard]] const std::vector<pretty_diagnostics::Report>& reports() const { return _reports; }

private:
    std::vector<pretty_diagnostics::Report> _reports;
};

/**
 * @brief Runs `arkoi::utils::analyze` and collects its reports.
 *
 * @param contents The source code to analyze.
 *
 * @return Everything that was reported, except for the progress.
 */
[[nodiscard]] std::vector<pretty_diagnostics::Report> analyze(const std::string& contents);

/**
 * @brief Returns the codes of all errors, where other reports like the progress are skipped.
 *
 * @param reports The reports to read from.
 *
 * @return The codes in the order of the reports, with "<none>" for an error without a code.
 */
[[nodiscard]] std::vector<std::string> error_codes(const std::vector<pretty_diagnostics::Report>& reports);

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
