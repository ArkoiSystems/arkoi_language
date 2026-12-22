#include <cstddef>
#include <string>
#include <utility>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "support/analyze.hpp"

using testing::ElementsAre;
using testing::IsEmpty;
using testing::Pair;
using namespace arkoi;

// Returns the row and the column of the first label, where both start at 0
static std::pair<size_t, size_t> first_label_position(const pretty_diagnostics::Report& report) {
    const auto& line_groups = report.file_groups().front().line_groups();
    const auto start = line_groups.begin()->second.labels().begin()->span().start();
    return { start.row(), start.column() };
}

TEST(Parser, ReportsAnIncompleteFileOnce) {
    for (const auto* source : {
             "fun",
             "fun[",
             "fun[c",
             "fun[c]",
             "fun main(",
             "fun main(a",
             "fun main(a @s32,",
             "fun main() @s32",
             "fun main() @s32:",
             "fun main() @s32:\n    return f(1,",
             "fun main() @s32:\n    return (1",
             "fun main() @s32:\n    x @s32 =",
             "fun main() @s32:\n    if true:",
             "fun main() @s32:\n    while true:\n        if true:",
             "fun main() @s32:\n    if true:\n        return 1\n    else",
         }) {
        EXPECT_THAT(test::error_codes(test::analyze(source)), ElementsAre("E2001")) << source;
    }
}

TEST(Parser, AcceptsCallingConventions) {
    const auto reports = test::analyze("fun[c] main() @s32:\n"
                                       "    return f(1)\n"
                                       "\n"
                                       "fun[arkoi] f(c @s32) @s32:\n"
                                       "    arkoi @s32 = c\n"
                                       "    return arkoi\n");
    EXPECT_THAT(test::error_codes(reports), IsEmpty());
}

TEST(Parser, ShowsTheEndOfABlockBehindItsLastLine) {
    const auto reports = test::analyze("fun f() @s32:\n"
                                       "    if true:\n"
                                       "\n"
                                       "fun main() @s32:\n"
                                       "    return 0\n");
    ASSERT_THAT(test::error_codes(reports), ElementsAre("E2001"));
    EXPECT_THAT(first_label_position(reports.front()), Pair(1, 12));
}

TEST(Parser, ShowsTheEndOfTheFileBehindItsLastLine) {
    const auto reports = test::analyze("fun f() @s32:\n"
                                       "    return 1\n"
                                       "\n"
                                       "fun main() @s32:\n"
                                       "\n"
                                       "# comment\n");
    ASSERT_THAT(test::error_codes(reports), ElementsAre("E2001"));
    EXPECT_THAT(first_label_position(reports.front()), Pair(3, 16));
}

TEST(Parser, ContinuesWithTheNextFunctionAfterAMissingBlock) {
    const auto reports = test::analyze("fun f() @s32:\n"
                                       "    if true:\n"
                                       "\n"
                                       "fun main() @s32:\n"
                                       "    x @foo = 1\n"
                                       "    return 0\n");
    ASSERT_THAT(test::error_codes(reports), ElementsAre("E2001", "E2001"));
    EXPECT_THAT(first_label_position(reports.back()), Pair(4, 7));
}

TEST(Parser, ContinuesWithTheNextFunctionAfterAMissingBody) {
    const auto reports = test::analyze("fun f() @s32:\n"
                                       "\n"
                                       "fun main() @s32:\n"
                                       "    x @foo = 1\n"
                                       "    return 0\n");
    ASSERT_THAT(test::error_codes(reports), ElementsAre("E2001", "E2001"));
    EXPECT_THAT(first_label_position(reports.front()), Pair(2, 0));
    EXPECT_THAT(first_label_position(reports.back()), Pair(3, 7));
}

TEST(Parser, ContinuesWithTheNextParameterAfterAnError) {
    const auto reports = test::analyze("fun main(1, a, , b @foo, c @s32) @s32:\n"
                                       "    return 0\n");
    ASSERT_THAT(test::error_codes(reports), ElementsAre("E2001", "E2001", "E2001", "E2001"));

    std::vector<size_t> columns;
    columns.reserve(reports.size());
    for (const auto& report : reports) {
        columns.push_back(first_label_position(report).second);
    }
    EXPECT_THAT(columns, ElementsAre(9, 13, 15, 20));
}

TEST(Parser, ContinuesAfterAnError) {
    const auto reports = test::analyze("fun f(1) @s32:\n"
                                       "    x @foo = 1\n"
                                       "    return 1 +\n"
                                       "\n"
                                       "foo\n"
                                       "\n"
                                       "fun main() @s32:\n"
                                       "    return )\n");

    std::vector<size_t> rows;
    for (const auto& report : reports) {
        EXPECT_EQ(report.code(), "E2001");
        rows.push_back(first_label_position(report).first);
    }
    EXPECT_THAT(rows, ElementsAre(0, 1, 2, 4, 7));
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
