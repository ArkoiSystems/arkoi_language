#include "arkoi_language/sem/name_resolver.hpp"

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/utils/diagnostics.hpp"
#include "arkoi_language/utils/utils.hpp"

using namespace arkoi::sem;

void NameResolver::resolve() {
    visit(_program);
}

void NameResolver::visit(ast::Program& node) {
    _scopes.push(node.table());

    // At first all functions are declared, as they can be called before their definition.
    for (const auto& item : node.statements()) {
        item->visit(match{
            [&](ast::Function& function) {
                // The start of the program calls main like a function of C.
                const auto standard = function.signature().is_main() ? CallingConvention::C : CallingConvention::Arkoi;

                const auto& written = function.convention();
                _declare(function.signature(), written ? written->value : standard);
            },
            [&](ast::ExternFunction& function) { _declare(function.signature(), function.convention().value); },
            // The program only contains functions.
            [](const auto&) { },
        });
    }

    for (const auto& item : node.statements()) {
        item->accept(*this);
    }

    _scopes.pop();
}

void NameResolver::_declare(ast::Signature& signature, CallingConvention convention) {
    const auto& name = signature.name().value();
    const auto text = name.span().substr();

    // The names of C functions appear in the assembly as they are, so they must not be one that the compiler uses.
    if (convention == CallingConvention::C && (text == START_SYMBOL || text.starts_with(ARKOI_SYMBOL_PREFIX))) {
        _diagnostics.report(reports::ReservedSymbol{
            .name = {
                .value = text,
                .span = name.span(),
            },
        });
    }

    // Always check nonexistence beforehand
    _check_non_existence<Function>(name, convention);
    signature.name().accept(*this);
}

void NameResolver::visit(ast::Function& node) {
    _scopes.push(node.signature().table());

    _resolve_parameters(node.signature());
    node.block()->accept(*this);

    _scopes.pop();
}

void NameResolver::visit(ast::ExternFunction& node) {
    _scopes.push(node.signature().table());

    _resolve_parameters(node.signature());

    _scopes.pop();
}

void NameResolver::_resolve_parameters(ast::Signature& signature) {
    std::vector<std::shared_ptr<Variable>> parameters;
    for (auto& parameter : signature.parameters()) {
        parameter.accept(*this);

        const auto& symbol = parameter.name().symbol();
        parameters.emplace_back(symbol, &std::get<Variable>(*symbol));
    }

    auto& function = std::get<Function>(*signature.name().symbol());
    function.set_parameters(std::move(parameters));
}

void NameResolver::visit(ast::Block& node) {
    _scopes.push(node.table());
    for (const auto& item : node.statements()) {
        item->accept(*this);
    }
    _scopes.pop();
}

void NameResolver::visit(ast::Parameter& node) {
    _check_non_existence<Variable>(node.name().value(), false);
    node.name().accept(*this);
}

void NameResolver::visit(ast::Identifier& node) {
    if (node.kind() == ast::Identifier::Kind::Function) {
        const auto symbol = _check_existence<Function>(node.value());
        node.set_symbol(symbol);
    } else if (node.kind() == ast::Identifier::Kind::Variable) {
        const auto symbol = _check_existence<Variable>(node.value());
        node.set_symbol(symbol);
    } else {
        throw utils::InternalError("This kind of identifier is not yet implemented");
    }
}

void NameResolver::visit(ast::Variable& node) {
    node.expression()->accept(*this);

    _check_non_existence<Variable>(node.name().value(), node.is_mutable());
    node.name().accept(*this);
}

void NameResolver::visit(ast::Return& node) {
    node.expression()->accept(*this);
}

void NameResolver::visit(ast::Binary& node) {
    node.left()->accept(*this);
    node.right()->accept(*this);
}

void NameResolver::visit(ast::Unary& node) {
    node.expression()->accept(*this);
}

void NameResolver::visit(ast::Cast& node) {
    node.expression()->accept(*this);
}

void NameResolver::visit(ast::Assign& node) {
    node.name().accept(*this);

    // A name that wasn't found has no symbol, and is already reported
    const auto& symbol = node.name().symbol();
    const auto* variable = symbol ? std::get_if<Variable>(symbol.get()) : nullptr;
    if (variable && !variable->is_mutable()) {
        _diagnostics.report(reports::FixedVariableChanged{
            .name = node.name().value().span().substr(),
            .declaration_span = variable->name().span(),
            .assignment_span = node.name().span(),
        });
    }

    node.expression()->accept(*this);
}

void NameResolver::visit(ast::Call& node) {
    node.name().accept(*this);

    for (const auto& argument : node.arguments()) {
        argument->accept(*this);
    }
}

void NameResolver::visit(ast::If& node) {
    node.condition()->accept(*this);

    node.branch()->accept(*this);

    if (node.next()) {
        node.next()->accept(*this);
    }
}

void NameResolver::visit(ast::While& node) {
    node.condition()->accept(*this);

    node.then()->accept(*this);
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
