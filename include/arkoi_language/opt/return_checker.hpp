#pragma once

#include "pretty_diagnostics/pretty_diagnostics.hpp"

#include "arkoi_language/opt/pass.hpp"

namespace arkoi::opt {
/**
 * @brief Reports every function whose end can be reached without returning a value.
 *
 * This is the case if the function still contains an `il::Unreachable` at the end. The pass must run together with
 * `SimplifyCFG`, which removes the ones that are never reached.
 */
class ReturnChecker final : public Pass {
public:
    /**
     * @brief Constructs a `ReturnChecker`.
     *
     * @param diagnostics The sink that receives all errors.
     */
    explicit ReturnChecker(pretty_diagnostics::DiagnosticSink& diagnostics) :
        _diagnostics(diagnostics) { }

    /** @brief Returns the name of the pass. */
    [[nodiscard]] std::string name() const override { return "ReturnChecker"; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool enter_module([[maybe_unused]] il::Module& module) override { return false; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool exit_module([[maybe_unused]] il::Module& module) override { return false; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool enter_function([[maybe_unused]] il::Function& function) override { return false; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool exit_function([[maybe_unused]] il::Function& function) override { return false; }

    /** @brief Does nothing, as the pass has no work to do here. */
    bool on_block([[maybe_unused]] il::BasicBlock& block) override { return false; }

    /** @brief Reports an error for every remaining `il::Unreachable`. */
    void finish(const il::Module& module) override;

private:
    pretty_diagnostics::DiagnosticSink& _diagnostics;
};
} // namespace arkoi::opt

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
