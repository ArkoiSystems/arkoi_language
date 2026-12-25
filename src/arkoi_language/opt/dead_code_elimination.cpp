#include "arkoi_language/opt/dead_code_elimination.hpp"

#include <algorithm>

#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::opt;
using namespace arkoi;

bool DeadCodeElimination::enter_function(il::Function& function) {
    _used.clear();

    for (const auto& block : function) {
        for (const auto& instruction : block) {
            for (const auto& use : instruction.uses()) {
                _used.insert(use);
            }
        }
    }

    return false;
}

bool DeadCodeElimination::on_block(il::BasicBlock& block) {
    return std::erase_if(block.instructions(), [&](auto& instruction) {
        return instruction.visit(match{
            [](const il::Call&) { return false; },
            [](const il::Argument&) { return false; },
            [](const il::Phi&) { return false; },
            [&](const auto& other) {
                const auto results = other.defs();
                if (results.empty()) {
                    return false;
                }

                return std::ranges::none_of(results, [&](const auto& result) { return _used.contains(result); });
            },
        });
    });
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
