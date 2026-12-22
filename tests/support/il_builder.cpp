#include "support/il_builder.hpp"

#include <format>
#include <optional>
#include <utility>

#include "arkoi_language/sem/calling_convention.hpp"

using namespace arkoi;

il::Function test::create_main(const sem::Type& return_type, std::vector<il::Variable> parameters) {
    return { "main", std::move(parameters), return_type, sem::CallingConvention::C };
}

void test::connect(il::BasicBlock* from, il::BasicBlock* to) {
    from->emplace_back<il::Goto>(to->label(), std::nullopt);
    from->set_next(to);
}

void test::connect(il::BasicBlock* from, il::BasicBlock* next, il::BasicBlock* branch, const il::Operand& condition) {
    from->emplace_back<il::If>(condition, next->label(), branch->label(), std::nullopt);
    from->set_next(next);
    from->set_branch(branch);
}

std::vector<std::string> test::instruction_texts(const il::BasicBlock& block) {
    std::vector<std::string> texts;
    texts.reserve(block.instructions().size());
    for (const auto& instruction : block.instructions()) {
        texts.push_back(std::format("{}", instruction));
    }

    return texts;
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
