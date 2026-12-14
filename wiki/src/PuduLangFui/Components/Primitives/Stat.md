---
type: module
path: "@root/src/PuduLangFui/Components/Primitives/Stat.pudu"
fidelity: Active
subsystem: "[[subsystems/Components]]"
grammar: "[[grammar/pudu]]"
depth_score: 0.61
depth_status: MEDIUM
depth_basis: computed from line counts, callers, and suite coverage
tags: [module, medium]
aliases: [PuduLangFui.Components.Primitives.Stat]
---

# PuduLangFui.Components.Primitives.Stat

## Purpose

A metric card displaying a headline figure, label, and semantic trend delta.

## Interface

### Signatures

```pudu
export type Trend = Neutral | Up | Down

export fn stat() -> H.Node

export fn label() -> H.Node

export fn value() -> H.Node

export fn delta(trend: Trend) -> H.Node

export fn note() -> H.Node

export fn style() -> Css.Block
```

### Linkage

- **Requires:** [[src/PuduLangFui/Core/Styling]] · [[src/PuduLangFui/Domain/Css]]

## Algorithm

1. Maps `Trend` variants to accessible labels through a `const` table and exposes `data-trend` for token-driven styling.
2. Uses `font-variant-numeric: tabular-nums` so aligned metrics stay steady as values update.

## Negative Logic (Prohibited Paths)

- ❌ Do not convey positive or negative direction through color alone; pair with a sign or label.

## Edge Cases

- Omitting `delta` or `note` collapses the grid gap cleanly.

## Depth

DEPTH 0.61 (MEDIUM). Part of [[subsystems/Components]], under [[grammar/pudu]].

## Grill Log

- **Q:** Should `Stat` format numbers itself?
  **A:** No; callers own locale and currency formatting and pass rendered text into `value()`. _Rejected:_ baking currency or locale assumptions into a primitive.

## Referenced by

[[src/PuduLangFui/Catalog/Catalog]] · [[src/PuduLangFui/Components/Primitives/_MOC]]
