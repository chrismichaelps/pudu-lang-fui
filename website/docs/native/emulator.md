---
title: Interactive Device Player
description: Split-pane Pudu source code, live iOS/Android/Web device previews, and an Event Console drawer with zero external build server.
---

# Interactive Device Player

<div class="fui-preview"><a href="../previews/native-emulator.html">Open the interactive Device Player preview</a></div>

`PuduLangFui.Native.Emulator` renders any `PuduLangFui.Native.Node` tree inside either a standalone device frame or a full split-pane interactive player pairing syntax-highlighted `App.pudu` source code with live iOS, Android, and Web previews.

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
  P.slider(0i32, 100i32, 5i32, 65i32, 2u32),
  P.stepper(1i32, 10i32, 1i32, 2i32, 3u32),
  P.button("Save", 4u32)
])

let html = Emulator.playerDocument("Settings", "Interactive preferences", source, Emulator.Ios, &ui)
```

## Reference

### `Platform`

| Variant | Wire Attribute | Bezel & Chrome |
| --- | --- | --- |
| `Ios` | `data-platform="ios"` | Rounded bezel, pill notch, centered title bar, animated pill switches. |
| `Android` | `data-platform="android"` | Compact punch-hole bezel, start-aligned app bar, elevated surfaces. |
| `Web` | `data-platform="web"` | Responsive browser viewport bar without phone chrome. |

### `project`

```pudu
export fn project(node: &N.Node) -> H.Node
```

Recursively projects a `Native.Node` tree into semantic HTML nodes with `data-fui-native`, `data-tag`, and resettable `data-init` attributes.

### `frame`

```pudu
export fn frame(title: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
```

Wraps `project(node)` inside a compact standalone device bezel, iOS/Android/Web switcher, light/dark toggle, and live event bar.

### `player`

```pudu
export fn player(title: Str, description: Str, source: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
```

Renders the full split-pane interactive player: header toolbar (`iOS` / `Android` / `Web`, Light/Dark, Copy, Reset), line-numbered build-time syntax-highlighted `App.pudu` code pane, collapsible timestamped Event Console drawer, and live device preview stage.

### `styles`

```pudu
export fn styles() -> Str
```

Returns the self-contained CSS stylesheet covering the split-pane shell, syntax tokens, Event Console, and iOS, Android, and Web themes.

### `script`

```pudu
export fn script() -> Str
```

Returns the minimal zero-dependency client script powering platform/theme switching, clipboard copy, state reset, bounded stepper and slider state, and timestamped Event Console logging.

### `document`

```pudu
export fn document(title: Str, defaultPlatform: Platform, node: &N.Node) -> Str
```

Produces a complete standalone HTML document using `frame`.

### `playerDocument`

```pudu
export fn playerDocument(title: Str, description: Str, source: Str, defaultPlatform: Platform, node: &N.Node) -> Str
```

Produces a complete standalone HTML document using the split-pane `player`.

## Synthetic Events

Interacting with controls inside the preview logs timestamped host events into the collapsible Event Console drawer:

| Control | Logged Event |
| --- | --- |
| `Button` | `Tapped(tag=..., title="...")` |
| `Toggle` | `Toggled(tag=..., on=...)` |
| `Field`, `Search`, `TextArea` | `Changed(tag=..., value="...")` |
| `Slider`, `Stepper`, `Segments` | `Valued(tag=..., value=...)` |
| Toolbar | `Platform(target=...)`, `Theme(mode=...)`, `Reset(state=initial)` |
