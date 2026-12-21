# Testing the rules for references on real code

Three parts of the compiler, written in the planned Arkoi. They can't be compiled yet, and only exist to judge the rules:

1. Whatever contains a reference follows the rules of a reference.
2. A value has one writer or many readers, until the last use of the reference.
3. Nobody writes lifetimes. A result that contains references belongs to `self`, or to all reference parameters.

| File | Original | Why |
|---|---|---|
| `1_scanner.ark` | `front/scanner.cpp` | Keeps references to the source and the diagnostics |
| `2_name_resolver.ark` | `sem/name_resolver.cpp`, `sem/symbol_table.tpp` | Shares symbols, and changes the tree while walking through it |
| `3_simplify_cfg.ark` | `opt/simplify_cfg.cpp`, parts of `il/cfg.cpp` | Changes a graph while walking through it |

The same code was translated to Rust, whose rules are similar, but which writes lifetimes. All three parts compile there and give the expected results for a small example. No function needs a lifetime in its signature.

## Findings

1. **Tokens can't refer to the source.** `next_token` changes the scanner and returns a token. If the token contained a reference, rule 3 would lock the scanner for as long as any token exists. Tokens store numbers instead, which `Span` nearly does today. If this turns out to be a common problem, a function could name the owner of its result.
2. **One copy is only there for the rules.** `remove_proxy_block` copies its goto instruction, as the compiler can't know that the loop changes other blocks only.
3. **Two rules catch real mistakes.** Changing the predecessors or the blocks while iterating over them is an error. In C++, only a comment warns about it.
4. **Graphs need ids.** Blocks and symbols are owned by a `Pool`, and everything else stores their ids. The code gets longer (`function.blocks[block].next` instead of `block.next()`), but not more complicated.
5. **Lambdas that change their surroundings don't work.** The scanner uses methods instead.

## Imports

`import front.reports` makes `reports.name` available, and `from front.token import Token` a single name.

## Syntax

The files use the syntax of [DESIGN.md](../DESIGN.md). Two forms in them aren't decided yet: `take(mut place)`, which leaves an empty value behind, and `type BlockId = Id[Block]`.

`mut` must be written at every call that changes something. That's useful in `3_simplify_cfg.ark`, where it separates `is_proxy_block(function, block)` from `remove_proxy_block(mut function, block)`, but repetitive in `NameResolver.visit`, where every call has it.
