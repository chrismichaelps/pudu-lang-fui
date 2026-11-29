---
title: Interactive Device Emulator
description: Live iOS and Android phone preview rendered directly in the browser with no external build server.
---

# Device Emulator

<div class="fui-preview"><a href="../previews/native-emulator.html">Open the interactive Device Emulator preview</a></div>

`PuduLangFui.Native.Emulator` renders any `PuduLangFui.Native.Node` tree inside an interactive phone frame directly in the browser.

## Example

```bash
pudu run examples/NativeShowcase.pudu > native-showcase.html
```

```pudu
import PuduLangFui.Native.Emulator as Emulator
import PuduLangFui.Native.Primitives as P

let ui = P.stack([
  P.heading("Settings"),
  P.toggle("Haptics", true, 1u32),
  P.button("Save", 2u32)
])

let html = Emulator.document("Settings", Emulator.Ios, &ui)
```

## Reference

### `Platform`

| Variant | Wire Attribute | Bezel & Chrome |
| --- | --- | --- |
| `Ios` | `data-platform="ios"` | Rounded bezel, pill notch, centered title bar, pill switches. |
| `Android` | `data-platform="android"` | Compact punch-hole bezel, left-aligned app bar, elevated cards. |

### `project`

```pudu
export fn project(node: &N.Node) -> H.Node
```

Recursively projects a `Native.Node` tree into semantic HTML nodes with `data-fui-native` and `data-tag` attributes.

### `frame`

```pudu
export fn frame(title: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
```

Wraps `project(node)` inside the interactive phone bezel, iOS/Android switcher, light/dark toggle, and live synthetic event bar.

### `styles`

```pudu
export fn styles() -> Str
```

Returns the self-contained CSS stylesheet covering iOS, Android, light, and dark device themes.

### `script`

```pudu
export fn script() -> Str
```

Returns the minimal client script powering platform switching, theme toggling, and live event logging.

### `document`

```pudu
export fn document(title: Str, defaultPlatform: Platform, node: &N.Node) -> Str
```

Produces a complete standalone HTML document ready to open in any browser or embed in static documentation.

## Synthetic Events

Interacting with controls inside the emulated phone logs live host events in the console bar beneath the device:

| Control | Logged Event |
| --- | --- |
| `Button` | `Tapped(tag=...)` |
| `Toggle` | `Toggled(tag=..., on=...)` |
| `Field`, `Search`, `TextArea` | `Changed(tag=..., value="...")` |
| `Slider`, `Segments` | `Valued(tag=..., value=...)` |
