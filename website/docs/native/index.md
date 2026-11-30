---
title: Native Mobile Overview
description: Typed iOS and Android UI components and an interactive iOS, Android, and Web device player in pure Pudu.
---

# Native Mobile

`PuduLangFui.Native` brings the same typed props, semantic design roles, and zero-runtime philosophy to native iOS and Android applications.

## Architecture

Every component returns a pure `PuduLangFui.Native.Node.Node` value:

- **On device**, the tree projects 1-to-1 onto native platform controls through `Std.Mobile.View` with zero virtual-machine overhead.
- **In documentation**, `PuduLangFui.Native.Emulator` renders the exact same tree inside an interactive iOS, Android, or Web device player directly in the browser.

## Modules

| Module | Role |
| --- | --- |
| `PuduLangFui.Native.Node` | Pure mobile UI node model and `windowStart` virtualization math. |
| `PuduLangFui.Native.Primitives` | 30 typed mobile primitives (typography, buttons, inputs, toggles, sliders, surfaces). |
| `PuduLangFui.Native.Composites` | Virtualized `flatList`, sections, headers, navigation routes/sheets, and agent elements. |
| `PuduLangFui.Native.Emulator` | Interactive iOS, Android, and Web device player with a live source editor, light/dark appearance, and an Events console. |

## Quick Example

```pudu
import PuduLangFui.Native.Composites as C
import PuduLangFui.Native.Emulator as Emulator
import PuduLangFui.Native.Primitives as P

let ui = P.stack([
  C.header("Inbox", "Native iOS & Android"),
  P.button("Compose", 1u32),
  P.toggle("Notifications", true, 2u32)
])

let html = Emulator.document("Inbox", Emulator.Ios, &ui)
```
