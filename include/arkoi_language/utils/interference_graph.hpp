#pragma once

#include <format>
#include <string>
#include <string_view>
#include <unordered_map>
#include <unordered_set>

#include "arkoi_language/utils/utils.hpp"

namespace arkoi::utils {
/**
 * @brief An undirected graph, where an edge connects two nodes that interfere with each other.
 *
 * The register allocator uses it for variables. Two of them interfere if they are needed at the same time, so they
 * can't share a register.
 *
 * @tparam Node The type of the nodes, which must be hashable and comparable.
 */
template <typename Node>
class InterferenceGraph final {
public:
    InterferenceGraph() = default;

    /**
     * @brief Adds a node without any edges, unless it already exists.
     *
     * @param node The node to add.
     */
    void add_node(const Node& node);

    /**
     * @brief Removes a node with all of its edges if it exists.
     *
     * @param node The node to remove.
     */
    void remove_node(const Node& node);

    /**
     * @brief Connects two nodes, which are added if they don't exist yet.
     *
     * Nothing happens if both nodes are the same, as a node can't interfere with itself.
     *
     * @param first The first node.
     * @param second The second node.
     */
    void add_edge(const Node& first, const Node& second);

    /**
     * @brief Checks if two nodes are connected.
     *
     * @param first The first node.
     * @param second The second node.
     * @return True if there is an edge between the nodes.
     */
    [[nodiscard]] bool is_interfering(const Node& first, const Node& second) const;

    /**
     * @brief Returns all nodes that are connected with a node.
     *
     * @param node The node to look for.
     * @return A copy of the connected nodes, which is empty if the node doesn't exist.
     */
    [[nodiscard]] std::unordered_set<Node> interferences(const Node& node) const;

    /** @brief Returns a copy of all nodes. */
    [[nodiscard]] std::unordered_set<Node> nodes() const;

    /** @brief Returns every node with the nodes that it's connected with. */
    [[nodiscard]] auto& adjacent(this auto& self) { return self._adjacent; }

private:
    std::unordered_map<Node, std::unordered_set<Node>> _adjacent;
};

/**
 * @brief Returns a graph in the DOT language of Graphviz, so it can be drawn.
 *
 * @param graph The graph to describe, whose nodes must have a `std::formatter`.
 * @return The graph, with one line for each node and each edge.
 */
template <typename Node>
std::string to_string(const InterferenceGraph<Node>& graph);
} // namespace arkoi::utils

namespace std {
template <typename Node>
struct formatter<arkoi::utils::InterferenceGraph<Node>> : TextFormatter<arkoi::utils::InterferenceGraph<Node>> { };
} // namespace std

#include "arkoi_language/utils/interference_graph.tpp"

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
