---
title: Interactive Device Player
description: Split-pane Pudu source with a live editor and sandboxed iOS, Android, and Web device previews, plus a collapsible Events console.
---

# Interactive Device Player

<div class="fui-preview"><a href="../previews/native-emulator.html">Open the interactive Device Player preview</a></div>

`PuduLangFui.Native.Emulator` renders any `PuduLangFui.Native.Node` tree inside either a standalone device frame or a split-pane player. The player pairs a line-numbered, syntax-highlighted `App.pudu` editor with a live device stage that shows the tree as iOS, Android, or Web.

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

## Layout

The player has three regions.

| Region | Contents |
| --- | --- |
| Header | Title, description, and a device readout such as `iOS · 393 × 852`, `Android · 412 × 915`, or `Web · responsive`. |
| Left pane | An `App.pudu` file tab, a live editor with line numbers and syntax highlighting, an error banner that shows line diagnostics, and a collapsible Events console. |
| Right pane | A stage holding the device chassis and the screen. |

The chassis depends on the platform. iOS draws a rounded body with a dynamic island and side keys. Android draws a body with a punch-hole camera. Web draws a browser window with an address bar. The screen is a sandboxed frame (`<iframe sandbox="allow-scripts">`) built by `Emulator.screenDocument(platform, &node)`.

The screen is laid out at the device's logical size and scaled into the bezel, the way a screenshot of a real device is. iOS is 393 × 845 points scaled by 0.707, Android is 412 × 891 dp scaled by 0.684, and Web is unscaled. A `[data-fui-logical]` layer holds the screen frame, lock screen, status bar, home indicator, and boot layer. Controls, fonts, the island or camera, and status icons therefore keep their real-device proportions. For example, the Android slider handle is a 4 × 44 dp Material handle on a 16 dp track.

The footer holds an Events toggle with an event count, the last logged event, an appearance button, and a sliding platform switcher for iOS, Android, and Web. Diagnostics appear in the editor's error banner. The switcher accepts arrow keys. The appearance button starts from the theme of the docs page.

Controls use the neutral default palette of the create page in both light and dark appearance. Danger buttons use a soft destructive tint so screens stay within the black-and-white palette.

On iOS and Android the device opens on a short boot screen. The boot layer assembles the Pudu logo — the stem rises, then the rounded bar sweeps in — before fading to the lock screen (about two seconds; skipped under reduced motion). The lock screen has a monochrome wallpaper, the live date and time, and a "slide to open" track. Drag the thumb past about 72% of the track, tap it, or press Enter or Space on it to unlock and launch into the app. Click the device's power key to lock it again. The status bar shows your local time, updated every 15 seconds. Web loads straight to the app. Motion respects reduced-motion settings.

## Reference

### `Platform`

| Variant | Wire Attribute | Bezel & Chrome |
| --- | --- | --- |
| `Ios` | `data-platform="ios"` | Rounded body with dynamic island, side keys, and a sliding pill switcher. |
| `Android` | `data-platform="android"` | Body with a punch-hole camera, start-aligned app bar, and elevated surfaces. |
| `Web` | `data-platform="web"` | Browser window with an address bar and no phone chrome. |

### `project`

```pudu
export fn project(node: &N.Node) -> H.Node
```

Recursively projects a `Native.Node` tree into semantic HTML nodes with `data-fui-native`, `data-tag`, and `data-init` attributes.

### `frame`

```pudu
export fn frame(title: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
```

Renders the device chassis and sandboxed screen with the footer, without the split-pane editor.

### `player`

```pudu
export fn player(title: Str, description: Str, source: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
```

Renders the full split-pane player: header, editable `App.pudu` pane with build-time highlighting, error banner, Events console, device stage, and footer.

### `screenDocument`

```pudu
export fn screenDocument(platform: Platform, node: &N.Node) -> Str
```

Produces the standalone HTML document loaded into the sandboxed screen. It contains the control styles, the projected tree, and the screen runtime.

### `styles`

```pudu
export fn styles() -> Str
```

Returns the self-contained stylesheet for the player shell, syntax tokens, Events console, and iOS, Android, and Web chassis.

### `script`

```pudu
export fn script() -> Str
```

Returns the zero-dependency player engine. It drives the editor, the evaluator, the Events console, appearance and platform switching, and the message bridge to the screen.

### `document`

```pudu
export fn document(title: Str, defaultPlatform: Platform, node: &N.Node) -> Str
```

Produces a complete standalone HTML document using `frame`.

### `playerDocument`

```pudu
export fn playerDocument(title: Str, description: Str, source: Str, defaultPlatform: Platform, node: &N.Node) -> Str
```

Produces a complete standalone HTML document using `player`.

## Messages

The player and the screen communicate with `postMessage`. The screen is sandboxed, so the player never reads its DOM directly.

| Direction | Message |
| --- | --- |
| Host to screen | `{source:'pudu-host', type:'config'}` |
| Host to screen | `{source:'pudu-host', type:'render'}` |
| Screen to host | `{source:'pudu-runtime', type:'ready'}` |
| Screen to host | `{source:'pudu-runtime', type:'rendered'}` |
| Screen to host | `{source:'pudu-runtime', type:'event'}` |

## Engine API

The player exposes its engine on `root._puduPlayer`.

| Member | Purpose |
| --- | --- |
| `getState` | Returns the current player state. |
| `updateFiles` | Replaces the source files shown in the editor. |
| `sendCodeChanges` | Sends edited source to the screen for re-render. |
| `setPlatform` | Switches the active platform. |
| `setTheme` | Switches between light and dark appearance. |
| `addStateListener` | Registers a callback for state changes. |
| `addLogListener` | Registers a callback for Events console entries. |

## Synthetic Events

Interacting with controls inside the screen, or with the player, logs a timestamped entry to the Events console.

| Source | Logged Event |
| --- | --- |
| `Button` | `Tapped(tag=..., title="...")` |
| `Toggle` | `Toggled(tag=..., on=...)` |
| `Field`, `Search`, `TextArea` | `Changed(tag=..., value="...")` |
| `Slider`, `Stepper`, `Segments` | `Valued(tag=..., value=...)` or `Valued(tag=..., index=..., label="...")` |
| Footer platform switcher | `Platform(target=...)` |
| Footer appearance button | `Theme(mode=...)` |
| Editor diagnostics | `Error(line=..., message="...")` |
| Lock screen | `Device(locked)` or `Device(unlocked)` |
