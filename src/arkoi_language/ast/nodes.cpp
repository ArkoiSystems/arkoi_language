#include "arkoi_language/ast/nodes.hpp"

#include <utility>

using namespace arkoi::ast;
using namespace arkoi;

std::string_view ast::to_string(Identifier::Kind kind) {
    switch (kind) {
#define X(element) \
    case Identifier::Kind::element: return #element;
        IDENTIFIER_KIND_TYPES
#undef X
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

std::string_view ast::to_string(Immediate::Kind kind) {
    switch (kind) {
#define X(element) \
    case Immediate::Kind::element: return #element;
        IMMEDIATE_KIND_TYPES
#undef X
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

std::string_view ast::to_string(Binary::Operator op) {
    switch (op) {
#define X(element, category) \
    case Binary::Operator::element: return #element;
        BINARY_OPERATOR_TYPES(X)
#undef X
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
}

std::string_view ast::to_string(Unary::Operator op) {
    switch (op) {
        case Unary::Operator::Negate: return "Negate";
        case Unary::Operator::Plus: return "Plus";
        case Unary::Operator::Not: return "Not";
    }

    // As the -Wswitch flag is set, this will never be reached.
    std::unreachable();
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
