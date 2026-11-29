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

Self-contained stylesheet and minimal client runtime script for `[[src/PuduLangFui/Native/Emulator]]`, supporting the split-pane code-and-device player across iOS, Android, and Web presentations in light and dark themes.

## Interface

### Constants

```pudu
export const PLAYER_STYLES: Str
export const PLAYER_SCRIPT: Str
```

## Algorithm

Holds two string constants:

1. `PLAYER_STYLES` defines custom properties and layout rules for the split-pane shell, header toolbar, line-numbered syntax-highlighted code pane, collapsible timestamped Event Console drawer, and three device presentations (`ios`, `android`, `web`) in both light and dark modes.
2. `PLAYER_SCRIPT` wires event delegation on `[data-fui-emulator]` roots for platform switching (`ios`, `android`, `web`), theme switching (`light`, `dark`), clipboard copy with fallback, full interactive state reset, console drawer expand/collapse/clear, and live interactive control state (buttons, animated toggles, live sliders with value readouts, bounded steppers with min/max clamping, segmented controls, text inputs, and pull-to-refresh).

## Negative Logic (Prohibited Paths)

- ❌ Never import runtime or effectful modules; this file belongs to the pure `Constants` layer.
- ❌ Never load external scripts, fonts, or network assets at runtime.

## Grill Log

- **Q:** Why separate the player stylesheet and client script into `Constants/EmulatorAssets.pudu` instead of keeping them inline in `Native/Emulator.pudu`?
  **A:** Separating fixed CSS and JS strings into `Constants/` honors the repository's layer discipline (magic strings and scripts live in `Constants/`, matching `DrawerScript`, `SidebarScript`, and `ToastScript`) and keeps both files concise and well under the 500-line module limit. _Rejected:_ growing `Emulator.pudu` past 500 lines with inline asset literals.

- **Q:** How should the interactive runtime handle state updates (stepper increment/decrement, slider readout, toggle animation, reset) without shipping a heavy virtual DOM or bundler?
  **A:** Event delegation on `[data-fui-emulator]` reads `data-*` metadata (`data-min`, `data-max`, `data-step`, `data-init`) and mutates only the affected control's attributes and text readout in O(1), logging a structured timestamped event into the console drawer. _Rejected:_ bundling a client-side virtual DOM or requiring a remote build server.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Native/Emulator]]
