---
type: module
path: "@root/src/PuduLangFui/Components/Composites/Timeline.pudu"
fidelity: Active
subsystem: "[[subsystems/Components]]"
grammar: "[[grammar/pudu]]"
depth_score: 0.62
depth_status: MEDIUM
depth_basis: computed from line counts, callers, and suite coverage
tags: [module, medium]
aliases: [PuduLangFui.Components.Composites.Timeline]
---

# PuduLangFui.Components.Composites.Timeline

## Purpose

A chronological event feed with status markers and connecting rails.

## Interface

### Signatures

```pudu
export type Status = Pending | Active | Complete | Failed

export fn timeline() -> H.Node

export fn item(status: Status) -> H.Node

export fn marker() -> H.Node

export fn body() -> H.Node

export fn heading() -> H.Node

export fn time() -> H.Node

export fn detail() -> H.Node

export fn style() -> Css.Block
```

### Linkage

- **Requires:** [[src/PuduLangFui/Core/Styling]] · [[src/PuduLangFui/Domain/Css]]

## Algorithm

1. Renders an ordered list (`ol`) where each item carries `data-status` dispatched through a `const` table.
2. Draws the vertical connector rail with a logical `::before` rule hidden on the last item.

## Negative Logic (Prohibited Paths)

- ❌ Do not use physical `left`/`margin-left` for the rail; use `inset-inline-start` and logical spacing.

## Edge Cases

- A single-item timeline hides the trailing connector rail automatically via `:last-child`.

## Depth

DEPTH 0.62 (MEDIUM). Part of [[subsystems/Components]], under [[grammar/pudu]].

## Grill Log

- **Q:** Why use an `<ol>` root instead of `<div>`?
  **A:** Events in a timeline are ordered chronologically, so `<ol>` conveys sequence to assistive tools. _Rejected:_ unsemantic `<div>` stacks.

## Referenced by

[[src/PuduLangFui/Catalog/Catalog]] · [[src/PuduLangFui/Components/Composites/_MOC]]
