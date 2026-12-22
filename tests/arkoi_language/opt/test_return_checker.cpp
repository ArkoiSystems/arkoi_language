#include <optional>
#include <string>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/opt/constant_propagation.hpp"
#include "arkoi_language/opt/return_checker.hpp"
#include "arkoi_language/opt/simplify_cfg.hpp"

#include "support/analyze.hpp"
#include "support/il_builder.hpp"
#include "support/report_collector.hpp"

using testing::ElementsAre;
using testing::IsEmpty;
using namespace arkoi;

static const il::Variable CONDITION("condition", sem::BOOL_TYPE, 0);
static const il::Variable PARAMETER("parameter", sem::BOOL_TYPE, 0);

/*
 * Only the branch for a true condition returns a value:
 *
 *        [ main_entry ]
 *         /          \
 *      [end]     [ main_exit ]
 */
static std::vector<std::string> check(const il::Operand& condition) {
    const auto source = pretty_diagnostics::make_source("@s32");

    il::Module module;
    auto& function = module.emplace_back(test::create_main(sem::S32_TYPE, { PARAMETER }));
    function.exit()->emplace_back<il::Return>(il::Immediate(0), std::nullopt);

    auto* end = function.emplace_back("end");
    end->emplace_back<il::Unreachable>(pretty_diagnostics::Span(source, 0, source->contents().size()));

    auto* entry = function.entry();
    entry->emplace_back<il::Assign>(CONDITION, condition, std::nullopt);
    test::connect(entry, end, function.exit(), CONDITION);

    test::ReportCollector collector;
    pretty_diagnostics::DiagnosticSink diagnostics(collector);

    // The order doesn't matter, as the check only looks at the final result.
    opt::PassManager checks;
    checks.add<opt::ReturnChecker>(diagnostics);
    checks.add<opt::ConstantPropagation>();
    checks.add<opt::SimplifyCFG>();
    checks.run(module);

    return test::error_codes(collector.reports());
}

TEST(ReturnChecker, AcceptsAnEndThatIsNeverReached) {
    EXPECT_THAT(check(il::Immediate(true)), IsEmpty());
}

TEST(ReturnChecker, ReportsAReachableEndOnce) {
    EXPECT_THAT(check(il::Immediate(false)), ElementsAre("E3008"));
    EXPECT_THAT(check(PARAMETER), ElementsAre("E3008"));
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
