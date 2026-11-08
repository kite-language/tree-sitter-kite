# Changelog

Versioned independently from the Kite compiler.

## 1.0.0
- Grammar rewritten for Kite 0.3: `class` (inheritance, methods), `match`/`case`, enums with data, f-strings with
  interpolation nodes, default / named / variadic parameters, tuple unpacking, `[T]` and `(A, B)` types,
  `alloc` / `alloc_n`, `extern`, `async`/`await`, compound assignment and bit operators.
- Fixed comment / blank lines directly after an indented block starts.
- 23 corpus tests; queries for Zed (highlights, brackets, indents, outline, overrides) and tags.
- Parser generated with ABI 14.

## 0.1.4 (before the move to the kite-language organization)
- Previous grammar (Kite 0.1: structs, enums, functions, control flow).
