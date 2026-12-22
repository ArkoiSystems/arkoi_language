#pragma once

#include <string>

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/utils/utils.hpp"

namespace arkoi::il {
/**
 * @brief Shows the control flow graph of a module in the DOT language of Graphviz.
 *
 * It's a view of the module, whose own text is the IL that the formatter of the module writes. Every block is a node
 * with its instructions and the operands that are live at its start and its end.
 */
class CFGView final {
public:
    /**
     * @brief Constructs a `CFGView`.
     *
     * @param module The module to show, whose functions are analyzed for their live operands when the view is
     * formatted.
     */
    explicit CFGView(Module& module) :
        _module(module) { }

    /** @brief Returns the module to show. */
    [[nodiscard]] auto& module(this auto& self) { return self._module; }

private:
    Module& _module;
};

/**
 * @brief Returns the control flow graph of a module in the DOT language of Graphviz.
 *
 * @param view The view to describe.
 * @return A single graph that contains all functions, which is the text that `--emit-cfg` writes to a file.
 */
std::string to_string(const CFGView& view);
} // namespace arkoi::il

namespace std {
template <>
struct formatter<arkoi::il::CFGView> : TextFormatter<arkoi::il::CFGView> { };
} // namespace std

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
