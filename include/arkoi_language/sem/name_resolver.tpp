#pragma once

template <typename Type, typename... Args>
void NameResolver::_check_non_existence(const front::Token& token, Args&&... args) {
    const auto [symbol, is_inserted] = _scopes.top()->insert<Type>(token, std::forward<Args>(args)...);
    if (is_inserted) {
        return;
    }

    _diagnostics.report(reports::IdentifierAlreadyTaken{
        .name = token.span().substr(),
        .first_span = symbol->name().span(),
        .second_span = token.span(),
    });
}

template <typename Type>
std::shared_ptr<Symbol> NameResolver::_check_existence(const front::Token& token) {
    const auto symbol = _scopes.top()->lookup<Type>(token);
    if (!symbol) {
        _diagnostics.report(reports::IdentifierNotFound{
            .kind = Type::KIND,
            .name = {
                .value = token.span().substr(),
                .span = token.span(),
            },
        });
    }

    return symbol;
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
