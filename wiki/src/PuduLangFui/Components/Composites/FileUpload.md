---
type: module
path: "@root/src/PuduLangFui/Components/Composites/FileUpload.pudu"
fidelity: Active
subsystem: "[[subsystems/Components]]"
grammar: "[[grammar/pudu]]"
depth_score: 0.63
depth_status: MEDIUM
depth_basis: computed from line counts, callers, and suite coverage
tags: [module, medium]
aliases: [PuduLangFui.Components.Composites.FileUpload]
---

# PuduLangFui.Components.Composites.FileUpload

## Purpose

An accessible file dropzone and selected-file list built on a native file input.

## Interface

### Signatures

```pudu
export type Density = Compact | Comfortable

export fn fileUpload(density: Density) -> H.Node

export fn dropzone(id: Str) -> H.Node

export fn input(id: Str, accept: Str, multiple: Bool) -> H.Node

export fn prompt() -> H.Node

export fn hint() -> H.Node

export fn list() -> H.Node

export fn fileItem() -> H.Node

export fn style() -> Css.Block
```

### Linkage

- **Requires:** [[src/PuduLangFui/Core/Styling]] · [[src/PuduLangFui/Domain/Css]]

## Algorithm

1. Pairs a `<label for=id>` dropzone with a visually hidden `<input type="file" id=id>` so keyboard, pointer, and screen-reader users invoke the platform file picker with zero required JavaScript.
2. Dispatches `Density` via a `const` table to `data-density`.

## Negative Logic (Prohibited Paths)

- ❌ Do not hide the file input with `display: none`, which removes it from keyboard focus.

## Edge Cases

- When `accept` is empty, the `accept` attribute is omitted so any file type is permitted.

## Depth

DEPTH 0.63 (MEDIUM). Part of [[subsystems/Components]], under [[grammar/pudu]].

## Grill Log

- **Q:** Why render the dropzone as a `<label>` linked to `<input type="file">`?
  **A:** Clicking or activating the dropzone opens the native file chooser even without client JavaScript. _Rejected:_ JS-only click forwarding on a `<div>`.

## Referenced by

[[src/PuduLangFui/Catalog/Catalog]] · [[src/PuduLangFui/Components/Composites/_MOC]]
