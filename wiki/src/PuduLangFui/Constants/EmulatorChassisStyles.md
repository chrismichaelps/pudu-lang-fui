---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorChassisStyles.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, native, emulator, styles]
aliases: [PuduLangFui.Constants.EmulatorChassisStyles]
---

# PuduLangFui.Constants.EmulatorChassisStyles

## Purpose

Typed `Std.Web.Style` statements for the device chassis, hardware buttons, status bar, dynamic island, lock screen, boot logo, and showcase layout of `[[src/PuduLangFui/Constants/EmulatorAssets]]`.

## Interface

### Signatures

```pudu
export fn statements() -> Array[S.Statement]
```

## Algorithm

Splits the device chassis, lock screen, boot animation, and showcase rules out of `EmulatorAssets` so both stylesheet modules stay flat, readable, and well under the 500-line module limit.

## Grill Log

- **Q:** Why split chassis, lock, and boot rules into a sibling `Constants` module?
  **A:** Keeping player chrome (`EmulatorAssets`) separate from device frame & lock/boot visuals (`EmulatorChassisStyles`) preserves clear cohesion and keeps both files comfortably below 500 lines. _Rejected:_ one monolithic 600-line stylesheet file.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Constants/EmulatorAssets]] · [[CHANGELOG]]
