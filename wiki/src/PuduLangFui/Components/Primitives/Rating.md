---
type: module
path: "@root/src/PuduLangFui/Components/Primitives/Rating.pudu"
fidelity: Active
subsystem: "[[subsystems/Components]]"
grammar: "[[grammar/pudu]]"
depth_score: 0.60
depth_status: MEDIUM
depth_basis: computed from line counts, callers, and suite coverage
tags: [module, medium]
aliases: [PuduLangFui.Components.Primitives.Rating]
---

# PuduLangFui.Components.Primitives.Rating

## Purpose

An accessible score indicator composed of filled and empty rating marks.

## Interface

### Signatures

```pudu
export type Size = Small | Medium | Large

export fn rating(size: Size, label: Str) -> H.Node

export fn item(filled: Bool) -> H.Node

export fn score() -> H.Node

export fn style() -> Css.Block
```

### Linkage

- **Requires:** [[src/PuduLangFui/Core/Styling]] · [[src/PuduLangFui/Domain/Css]]

## Algorithm

1. Sets `role="img"` and `aria-label` on the root so screen readers announce the summary score rather than individual marks.
2. Dispatches `Size` via a `const` table to `data-size` and styles filled marks with `$primary` and unfilled marks with `$muted`.

## Negative Logic (Prohibited Paths)

- ❌ Do not expose decorative marks to assistive technologies without a root `aria-label`.

## Edge Cases

- Works with any number of marks (five-star, ten-point, or custom scales).

## Depth

DEPTH 0.60 (MEDIUM). Part of [[subsystems/Components]], under [[grammar/pudu]].

## Grill Log

- **Q:** Why require a `label` argument on `rating`?
  **A:** Visual star rows are unreadable to screen readers without an explicit summary such as `"4 out of 5"`. _Rejected:_ optional accessibility labels.

## Referenced by

[[src/PuduLangFui/Catalog/Catalog]] · [[src/PuduLangFui/Components/Primitives/_MOC]]
