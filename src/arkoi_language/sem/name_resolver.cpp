#include "arkoi_language/sem/name_resolver.hpp"

#include "arkoi_language/ast/nodes.hpp"
#include "arkoi_language/utils/diagnostics.hpp"

using namespace arkoi::sem;

void NameResolver::resolve() {
    visit(_program);
}

void NameResolver::visit(ast::Program& node) {
    _scopes.push(node.table());

    // At first all function prototypes are name resolved.
    for (const auto& item : node.statements()) {
        auto* function = dynamic_cast<ast::Function*>(item.get());
        if (function) {
            _visit_as_prototype(*function);
        }
    }

    for (const auto& item : node.statements()) {
        item->accept(*this);
    }

    _scopes.pop();
}

void NameResolver::_visit_as_prototype(ast::Function& node) {
    const auto& name = node.name().value();
    const auto text = name.span().substr();

    const auto default_convention = text == MAIN_FUNCTION ? CallingConvention::C : CallingConvention::Arkoi;
    const auto& written_convention = node.convention();
    const auto convention = written_convention ? written_convention->value : default_convention;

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
    node.name().accept(*this);
}

void NameResolver::visit(ast::Function& node) {
    _scopes.push(node.table());

    std::vector<std::shared_ptr<Variable>> parameters;
    for (auto& parameter : node.parameters()) {
        parameter.accept(*this);

        const auto& symbol = parameter.name().symbol();
        parameters.emplace_back(symbol, &std::get<Variable>(*symbol));
    }

    auto& function = std::get<Function>(*node.name().symbol());
    function.set_parameters(std::move(parameters));

    node.block()->accept(*this);
    _scopes.pop();
}

void NameResolver::visit(ast::Block& node) {
    _scopes.push(node.table());
    for (const auto& item : node.statements()) {
        item->accept(*this);
    }
    _scopes.pop();
}

void NameResolver::visit(ast::Parameter& node) {
    _check_non_existence<Variable>(node.name().value());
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

    _check_non_existence<Variable>(node.name().value());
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
