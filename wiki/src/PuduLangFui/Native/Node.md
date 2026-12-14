---
type: module
path: "@root/src/PuduLangFui/Native/Node.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, native, mobile]
aliases: [PuduLangFui.Native.Node]
---

# PuduLangFui.Native.Node

## Purpose

Pure mobile UI node model with 1-to-1 structural parity to native iOS and Android host view trees, including styled `Box` containers, floating `Toast` overlays, GPU-composited `Opacity` wrappers, 2D `Canvas` surfaces, modal `BottomSheet` panels with detents, and Pudu 0.1.4 controls (`Wheel`, `DatePicker`, `PageIndicator`, `ColorWell`, `WebView`, and `Video`).

## Interface

### Signatures

```pudu
export fn windowStart(visible: UInt32, total: UInt32, size: UInt32) -> UInt32
```

### Text flow

```pudu
export type Cut = TailCut | MiddleCut | HeadCut
export type Wrapping = Plain | Balanced | Pretty
export type Flow = { lines: UInt32, cut: Cut, wrapping: Wrapping }
```

### Constructors added in 0.1.4

- `Flowing(Flow, Node)` limits the lines of the text it wraps. A `lines` value of 0 is unlimited.
- `Covered(UInt32, Node)` hides the given number of points at the top of a scroll area, such as a header that overlaps the content.

## Algorithm

`windowStart` places `visible` a quarter of `size` from the start of the window and clamps to `total - size`, keeping virtualized list windows bounded regardless of total item count.

## Grill Log

- **Q:** Why define `Native.Node` inside `pudu-lang-fui` instead of importing a platform-only module?
  **A:** `pudu-lang-fui` targets published `pudu 0.1.4`. A pure 1-to-1 node model lets all checks pass on 0.1.4, powers the browser iOS/Android device emulator immediately, and projects onto native mobile hosts through `[[src/PuduLangFui/Native/Device]]`. _Rejected:_ coupling the package to unreleased stdlib modules.

- **Q:** Why does the projection onto the host view tree live in `Native.Device` and not in this module?
  **A:** This module stays a data model with no host types, so the emulator and tests can use it without the host view library. `Native.Device` alone knows the host view tree. _Rejected:_ a `view` function here, which would make every node consumer depend on the host types.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[CHANGELOG]] · [[src/PuduLangFui/Native/Device]] · [[src/PuduLangFui/Native/Primitives]] · [[src/PuduLangFui/Native/Composites]] · [[src/PuduLangFui/Native/Emulator]]
