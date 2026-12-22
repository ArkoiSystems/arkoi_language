#include "arkoi_language/il/il_printer.hpp"

#include <print>

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/il/instruction.hpp"

using namespace arkoi::il;

void ILPrinter::visit(Module& module) {
    for (auto& function : module) {
        function.accept(*this);
    }
}

void ILPrinter::visit(Function& function) {
    std::print(_output, "fun[{}] {}(", function.convention(), function.name());

    for (size_t index = 0; index < function.parameters().size(); index++) {
        auto& parameter = function.parameters()[index];
        std::print(_output, "${}.0 @{}", parameter.name(), parameter.type());

        if (index != function.parameters().size() - 1) {
            std::print(_output, ", ");
        }
    }

    std::print(_output, ") @{}:\n", function.type());

    for (auto& block : function) {
        block.accept(*this);
    }

    std::print(_output, "\n");
}

void ILPrinter::visit(BasicBlock& block) {
    std::print(_output, "{}:\n", block.label());

    for (auto& instruction : block.instructions()) {
        std::print(_output, "  ");
        instruction.accept(*this);
        std::print(_output, "\n");
    }
}

void ILPrinter::visit(Return& instruction) {
    std::print(_output, "ret {}", instruction.value());
}

void ILPrinter::visit(Binary& instruction) {
    const auto& result = instruction.result();
    std::print(_output,
               "{} @{} = {} @{} {}, {}",
               result,
               result.type(),
               instruction.op(),
               instruction.op_type(),
               instruction.left(),
               instruction.right());
}

void ILPrinter::visit(Cast& instruction) {
    const auto& result = instruction.result();
    std::print(_output, "{} @{} = cast @{} {}", result, result.type(), instruction.from(), instruction.source());
}

void ILPrinter::visit(Argument& argument) {
    std::print(_output, "arg @{} {}", argument.source().type(), argument.source());
}

void ILPrinter::visit(Call& instruction) {
    const auto& result = instruction.result();
    std::print(_output,
               "{} @{} = call[{}] {}, {}",
               result,
               result.type(),
               instruction.convention(),
               instruction.name(),
               instruction.arguments().size());
}

void ILPrinter::visit(Goto& instruction) {
    std::print(_output, "goto {}", instruction.label());
}

void ILPrinter::visit([[maybe_unused]] Unreachable& instruction) {
    std::print(_output, "unreachable");
}

void ILPrinter::visit(If& instruction) {
    std::print(_output, "if {} then {} else {}", instruction.condition(), instruction.branch(), instruction.next());
}

void ILPrinter::visit(Alloca& instruction) {
    const auto& result = instruction.result();
    std::print(_output, "{} @{} = alloca", result, result.type());
}

void ILPrinter::visit(Store& instruction) {
    const auto& result = instruction.result();
    std::print(_output, "{} @{} = store {}", result, result.type(), instruction.source());
}

void ILPrinter::visit(Load& instruction) {
    const auto& result = instruction.result();
    std::print(_output, "{} @{} = load {}", result, result.type(), instruction.source());
}

void ILPrinter::visit(Phi& instruction) {
    const auto& result = instruction.result();
    std::print(_output, "{} @{} = phi [ ", result, result.type());

    for (auto it = instruction.incoming().begin(); it != instruction.incoming().end(); ++it) {
        const auto& [block, value] = *it;
        std::print(_output, "{}: {}", block, value);

        if (std::next(it) != instruction.incoming().end()) {
            std::print(_output, ", ");
        }
    }

    std::print(_output, " ]");
}

void ILPrinter::visit(Assign& instruction) {
    const auto& result = instruction.result();
    std::print(_output, "{} @{} = {}", result, result.type(), instruction.value());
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
