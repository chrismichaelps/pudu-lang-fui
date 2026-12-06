---
type: module
path: "@root/src/PuduLangFui/Components/Primitives/Banner.pudu"
fidelity: Active
subsystem: "[[subsystems/Components]]"
grammar: "[[grammar/pudu]]"
depth_score: 0.62
depth_status: MEDIUM
depth_basis: computed from line counts, callers, and suite coverage
tags: [module, medium]
aliases: [PuduLangFui.Components.Primitives.Banner]
---

# PuduLangFui.Components.Primitives.Banner

## Purpose

A full-width announcement or status bar for application-level notices.

## Interface

### Signatures

```pudu
export type Tone = Neutral | Accent | Warning | Destructive

export fn banner(tone: Tone) -> H.Node

export fn content() -> H.Node

export fn title() -> H.Node

export fn description() -> H.Node

export fn actions() -> H.Node

export fn style() -> Css.Block
```

### Linkage

- **Requires:** [[src/PuduLangFui/Core/Styling]] · [[src/PuduLangFui/Domain/Css]]

## Algorithm

1. Dispatches the ARIA role through a `const` table (`destructive` maps to `alert`, all other tones default to `status`).
2. Renders a responsive flex container with leading copy and trailing actions using logical properties and theme tokens.

## Negative Logic (Prohibited Paths)

- ❌ Do not use physical `left`/`right` properties.
- ❌ Do not interrupt assistive technology with `role="alert"` for non-destructive announcements.

## Edge Cases

- Without `actions()`, `content()` spans the full width cleanly.

## Depth

DEPTH 0.62 (MEDIUM). Part of [[subsystems/Components]], under [[grammar/pudu]].

## Grill Log

- **Q:** How does `Banner` differ from `Alert`?
  **A:** `Alert` is an in-flow callout card with an icon grid; `Banner` is a horizontal bar built for top-of-page notices and action rows. _Rejected:_ overloading `Alert` with a layout flag.

## Referenced by

[[src/PuduLangFui/Catalog/Catalog]] · [[src/PuduLangFui/Components/Primitives/_MOC]]
