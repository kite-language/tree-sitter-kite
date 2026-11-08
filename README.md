# tree-sitter-kite

[tree-sitter](https://tree-sitter.github.io) grammar for [Kite](https://github.com/kite-language/kite) (`.ki`).
Used by the Zed extension ([zed-kite](https://github.com/kite-language/zed-kite)); also works in Neovim and Helix.

It covers the whole language: classes, structs, enums with data, `match`/`case`, f-strings, default / named /
variadic parameters, typed lists and tuples, `ptr<T>`, `alloc`, `extern`, compound assignment and bit operators.

## Develop
```
npm install
npm run generate     # regenerates src/ (ABI 14)
npm test             # 23 corpus tests (test/corpus)
```
`queries/` holds `highlights.scm`, `brackets.scm`, `indents.scm`, `outline.scm`, `overrides.scm`, `tags.scm`.
`samples/` are real Kite programs: CI checks that each one parses without errors.

## Versions
Versioned on its own, see `CHANGELOG.md`. `scripts/bump-version.sh X.Y.Z` updates all version fields (it never runs git).
