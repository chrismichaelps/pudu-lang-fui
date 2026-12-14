---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorScreenWidgets.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, native, emulator, styles]
aliases: [PuduLangFui.Constants.EmulatorScreenWidgets]
---

# PuduLangFui.Constants.EmulatorScreenWidgets

## Purpose

Typed `Std.Web.Style` statements for the interactive native widgets (sliders, steppers, segments, progress, activity, symbols, images, recycled lists, toasts, canvas, pickers, webview, video, and bottom sheet) of `[[src/PuduLangFui/Constants/EmulatorScreen]]`.

## Interface

### Signatures

```pudu
export fn statements() -> Array[S.Statement]
```

## Algorithm

Splits the interactive widget and overlay rules out of `EmulatorScreen` so both stylesheet modules stay flat, readable, and comfortably under the 500-line module limit.

## Grill Log

- **Q:** Why split widget rules into a sibling `Constants` module?
  **A:** Keeping tokens/layout/surfaces/buttons/inputs/toggles in `EmulatorScreen` and interactive widgets/media/sheets in `EmulatorScreenWidgets` keeps both files cohesive and well below 500 lines. _Rejected:_ one monolithic stylesheet file.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Constants/EmulatorScreen]] · [[CHANGELOG]]
