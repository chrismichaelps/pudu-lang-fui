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

## Algorithm

`windowStart` places `visible` a quarter of `size` from the start of the window and clamps to `total - size`, keeping virtualized list windows bounded regardless of total item count.

## Grill Log

- **Q:** Why define `Native.Node` inside `pudu-lang-fui` instead of importing a platform-only module?
  **A:** `pudu-lang-fui` targets published `pudu 0.1.3`. A pure 1-to-1 node model lets all checks pass on 0.1.3, powers the browser iOS/Android device emulator immediately, and projects directly onto native mobile hosts. _Rejected:_ coupling the package to unreleased stdlib modules.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[src/PuduLangFui/Native/Primitives]] · [[src/PuduLangFui/Native/Composites]] · [[src/PuduLangFui/Native/Emulator]]
