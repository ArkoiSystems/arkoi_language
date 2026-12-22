#pragma once

#include <string>

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/utils/utils.hpp"

namespace arkoi::ast {
/**
 * @brief Shows the AST of a program as a tree, where lines connect the nodes with their children.
 *
 * It's a view of the program for debugging and for the snapshots of the parser, as the AST has no text of its own.
 */
class TreeView final {
public:
    /**
     * @brief Constructs a `TreeView`.
     *
     * @param program The program to show.
     */
    explicit TreeView(Program& program) :
        _program(program) { }

    /** @brief Returns the program to show. */
    [[nodiscard]] auto& program(this auto& self) { return self._program; }

private:
    Program& _program;
};

/**
 * @brief Returns the AST of a program as a tree.
 *
 * @param view The view to describe.
 * @return One line for each node (e.g. `Binary[op=Add]`), indented below its parent.
 */
std::string to_string(const TreeView& view);
} // namespace arkoi::ast

namespace std {
template <>
struct formatter<arkoi::ast::TreeView> : TextFormatter<arkoi::ast::TreeView> { };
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
