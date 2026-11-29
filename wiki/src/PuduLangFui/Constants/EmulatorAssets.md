---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorAssets.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, native, emulator]
aliases: [PuduLangFui.Constants.EmulatorAssets]
---

# PuduLangFui.Constants.EmulatorAssets

## Purpose

Self-contained stylesheet for `[[src/PuduLangFui/Native/Emulator]]`, styling the split-pane live code editor, diagnostic banner, collapsible Event Console drawer, and iOS, Android, and Web device frames in light and dark modes.

## Interface

### Constants

```pudu
export const PLAYER_STYLES: Str
```

## Algorithm

Defines custom properties and logical-property layout rules for the split-pane player shell, header toolbar, layered syntax-highlighted live editor with line-number gutter, diagnostic status pills and error banner, collapsible timestamped Event Console drawer, and three device presentations (`ios`, `android`, `web`) in both light and dark themes.

## Negative Logic (Prohibited Paths)

- ❌ Never import runtime or effectful modules; this file belongs to the pure `Constants` layer.
- ❌ Never load external stylesheets or fonts at runtime.

## Grill Log

- **Q:** Why separate the player stylesheet into `Constants/EmulatorAssets.pudu` and the live engine into `Constants/EmulatorEngine.pudu`?
  **A:** Separating CSS and engine runtime into dedicated `Constants/` modules honors the repository's layer discipline and keeps every file well under the 500-line module limit. _Rejected:_ combining large CSS and JS literals in `Native/Emulator.pudu`.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Native/Emulator]]
