#include "arkoi_language/opt/constant_folding.hpp"

#include "arkoi_language/il/operand.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::opt;
using namespace arkoi;

bool ConstantFolding::on_block(il::BasicBlock& block) {
    bool changed = false;

    for (auto& instruction : block.instructions()) {
        if (!instruction.is_constant()) {
            continue;
        }

        if (auto* const cast = std::get_if<il::Cast>(&instruction)) {
            const auto value = _cast(*cast);
            instruction = il::Assign(cast->result(), value, cast->span());
            changed = true;
        }
    }

    return changed;
}

il::Immediate ConstantFolding::_cast(il::Cast& instruction) {
    auto expression = std::get<il::Immediate>(instruction.source());

    return std::visit([&](const auto& value) { return _evaluate_cast(instruction.result().type(), value); },
                      expression);
}

il::Immediate ConstantFolding::_evaluate_cast(const sem::Type& to, auto expression) {
    return std::visit(match{ [&](const sem::Integral& type) -> il::Immediate {
                                if (type.sign()) {
                                    switch (type.size()) {
                                        case Size::BYTE: return static_cast<int32_t>(static_cast<int8_t>(expression));
                                        case Size::WORD: return static_cast<int32_t>(static_cast<int16_t>(expression));
                                        case Size::DWORD: return static_cast<int32_t>(expression);
                                        case Size::QWORD: return static_cast<int64_t>(expression);
                                    }
                                } else {
                                    switch (type.size()) {
                                        case Size::BYTE: return static_cast<uint32_t>(static_cast<uint8_t>(expression));
                                        case Size::WORD:
                                            return static_cast<uint32_t>(static_cast<uint16_t>(expression));
                                        case Size::DWORD: return static_cast<uint32_t>(expression);
                                        case Size::QWORD: return static_cast<uint64_t>(expression);
                                    }
                                }

                                std::unreachable();
                            },
                             [&](const sem::Floating& type) -> il::Immediate {
                                 switch (type.size()) {
                                     case Size::DWORD: return static_cast<float>(expression);
                                     case Size::QWORD: return static_cast<double>(expression);
                                     default: std::unreachable();
                                 }
                             },
                             [&](const sem::Boolean&) -> il::Immediate { return static_cast<bool>(expression); } },
                      to);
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
