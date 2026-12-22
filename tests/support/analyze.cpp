#include "support/analyze.hpp"

#include <tuple>

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/driver.hpp"

#include "support/report_collector.hpp"

using namespace arkoi;

std::vector<pretty_diagnostics::Report> test::analyze(const std::string& contents) {
    ReportCollector collector;
    pretty_diagnostics::DiagnosticSink diagnostics(collector);
    diagnostics.set_filter(utils::hide_progress);

    const utils::CompileOptions options{
        .opt_level = utils::OptimizationLevel::None,
        .runtime = utils::Runtime::Libc,
        .emit_assembly = false,
        .emit_cfg = false,
        .emit_il = false,
    };
    std::ignore = utils::compile(pretty_diagnostics::make_source(contents), options, diagnostics);
    return collector.reports();
}

std::vector<std::string> test::error_codes(const std::vector<pretty_diagnostics::Report>& reports) {
    std::vector<std::string> codes;
    for (const auto& report : reports) {
        if (report.severity() == pretty_diagnostics::Severity::Error) {
            codes.push_back(report.code().value_or("<none>"));
        }
    }

    return codes;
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
