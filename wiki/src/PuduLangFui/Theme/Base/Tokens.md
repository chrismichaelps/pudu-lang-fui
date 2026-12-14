---
type: module
path: "@root/src/PuduLangFui/Theme/Base/Tokens.pudu"
fidelity: Active
subsystem: "[[subsystems/Styling]]"
grammar: "[[grammar/pudu]]"
depth_score: 0.97
depth_status: DEEP
depth_basis: computed from line counts, callers, and suite coverage
tags: [module, deep]
aliases: [PuduLangFui.Theme.Base.Tokens]
---

# PuduLangFui.Theme.Base.Tokens

## Purpose

The derive that turns any aspect record into custom-property declarations.

## Interface

### Signatures

```pudu
export attribute token(Str)

export trait Spelled {
  fn spelled(self: &Self) -> Str
}

impl Spelled for Str

impl Spelled for Color.Pair

export trait Tokens {
  fn tokens(self: &Self) -> Array[(Str, Str)]
}

export derive Tokens for T: Record
```

### Linkage

- **Requires:** [[src/PuduLangFui/Domain/Color]] · [[src/PuduLangFui/Utils/Spelling]]

## Algorithm

1. For each field, spell the name in kebab case, or use its `@token("name")` attribute, and spell the value through `Spelled`. The `token(Str)` declaration lives here because 0.1.4 admits an attribute only where its declaration names it and its argument kind.

## Negative Logic (Prohibited Paths)

- ❌ Do not read a field's value through a static call on its type (pudu-lang#457).
- ❌ Do not read `token` without this declaration: 0.1.4 reports E3104, and the derive cannot run.

## Edge Cases

- A record with no fields answers nothing.

## Depth

DEPTH 0.97 (DEEP). Part of [[subsystems/Styling]], under [[grammar/pudu]].

## Grill Log

- **Q:** Hand-written lists or a derive?
  **A:** A derive. _Rationale:_ adding a field adds a token and nothing can be forgotten. _Rejected:_ one function per aspect.
- **Q:** Why declare `token(Str)` in the derive module?
  **A:** 0.1.4 admits an attribute only where a declaration names it and its argument kinds. Every caller imports this module to reach `Tokens`, so the declaration travels with the derive. _Rejected:_ an implicit compiler list (unchecked and global).

## Referenced by

[[CHANGELOG]] · [[grammar/pudu]] · [[handoffs/2026-12-05-pudu-0-1-4]] · [[src/PuduLangFui/Theme/Aspects/Elevation]] · [[src/PuduLangFui/Theme/Aspects/Iconography]] · [[src/PuduLangFui/Theme/Aspects/Motion]] · [[src/PuduLangFui/Theme/Aspects/Palette]] · [[src/PuduLangFui/Theme/Aspects/Shape]] · [[src/PuduLangFui/Theme/Aspects/Spacing]] · [[src/PuduLangFui/Theme/Aspects/Typography]] · [[src/PuduLangFui/Theme/Base/_MOC]] · [[src/PuduLangFui/Theme/Build/Theme]]
