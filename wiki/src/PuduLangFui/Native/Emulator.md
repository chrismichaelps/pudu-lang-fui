---
type: module
path: "@root/src/PuduLangFui/Native/Emulator.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, native, mobile, emulator]
aliases: [PuduLangFui.Native.Emulator]
---

# PuduLangFui.Native.Emulator

## Purpose

Interactive device player for `[[src/PuduLangFui/Native/Node]]` trees. The split-pane player pairs an editable `App.pudu` source pane with a device stage. The device chassis (iOS with a Dynamic Island, Android with a punch-hole camera, or a Web browser window) hosts a sandboxed screen that renders the tree. The engine in `[[src/PuduLangFui/Constants/EmulatorEngine]]` drives the editor and the message bridge, and the screen runtime in `[[src/PuduLangFui/Constants/EmulatorRuntime]]` mounts and reports interactions.

## Interface

### Signatures

```pudu
export type Platform = Ios | Android | Web
export fn project(node: &N.Node) -> H.Node
export fn frame(title: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
export fn player(title: Str, description: Str, source: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
export fn screenDocument(platform: Platform, node: &N.Node) -> Str
export fn styles() -> Str
export fn script() -> Str
export fn document(title: Str, defaultPlatform: Platform, node: &N.Node) -> Str
export fn playerDocument(title: Str, description: Str, source: Str, defaultPlatform: Platform, node: &N.Node) -> Str
export fn showcase(title: Str, node: &N.Node) -> H.Node
export fn showcaseDocument(title: Str, node: &N.Node) -> Str
```

### Linkage

- **Requires:** `[[src/PuduLangFui/Constants/EmulatorAssets]]`, `[[src/PuduLangFui/Constants/EmulatorEngine]]`, `[[src/PuduLangFui/Constants/EmulatorIcons]]`, `[[src/PuduLangFui/Constants/EmulatorRuntime]]`, `[[src/PuduLangFui/Constants/EmulatorScreen]]`, `[[src/PuduLangFui/Native/Node]]`, `[[src/PuduLangFui/Utils/Paint]]`

## Algorithm

1. `project` walks `N.Node` recursively and emits semantic HTML with `data-fui-native`, `data-tag`, and initial state attributes (`data-init`, `data-min`, `data-max`, `data-step`). This markup is the screen's first paint, before the runtime runs.
2. `screenDocument` wraps `project(node)` in a complete standalone document. It carries the platform and theme on its root (`data-platform`, `data-theme`), the control styles from `EmulatorScreen`, and the runtime script.
3. `device` places that document in an `<iframe sandbox="allow-scripts" srcdoc=...>` inside the chassis. The screen is laid out at the platform's logical size (iOS 393×845 points, Android 412×891 dp, Web unscaled) inside a `[data-fui-logical]` layer, and that layer is scaled into the bezel: iOS by 0.707, Android by 0.684, Web by 1. The layer holds the screen frame, lock screen, status bar, home indicator, and boot layer, so controls, fonts, the island or camera, and status icons keep real-device proportions. The runtime's safe-area insets are 54/34 (iOS) and 38/24 (Android) logical units. The device adds the status bar (the viewer's local time, refreshed every 15 seconds, with the island, signal, Wi-Fi, and battery glyphs; on iOS the time and icons are centered beside the island, and on Android the time stays left and the icons right), the Web address bar on the Web platform, and the home indicator.
4. `codePane` builds the left pane: an `App.pudu` file tab, a line-numbered gutter, a build-time highlighted overlay under the editable `<textarea data-fui-editor>`, an error banner, and a collapsible Events console.
5. `footer` builds the bottom bar: the Events toggle with its count, the last event, the appearance button, and a sliding radiogroup switcher for iOS, Android, and Web.
6. `player` assembles the header (title, description, and a device readout such as "iOS · 393 × 852"), the split body (code pane and stage), and the footer. The header has no info, Copy, Share, or Reset buttons.
7. `frame` builds the stage and footer without the code pane, for standalone previews. `document` and `playerDocument` wrap these in complete pages, and `styles` and `script` expose the player stylesheet and engine. Flowing and covered nodes preview with a line clamp, `text-wrap` for balanced breaks, and scroll padding for the covered top. A browser places an ellipsis only at the end of a clamped line, so `MiddleCut` and `HeadCut` preview as `TailCut`.
8. `showcase` renders the same node on an iOS and an Android device side by side, each already unlocked (`data-locked="false"`) with the boot layer off (`data-boot="off"`) and no editor or footer. `showcaseDocument` wraps it in a complete page. The Native landing page uses both.
8. On iOS and Android, `device` opens on a brief boot layer. The boot layer assembles the Pudu logo — the stem rises, then the rounded bar sweeps in — before fading to the lock screen (about two seconds; skipped under reduced motion). The lock screen has a monochrome wallpaper, the live date and time (centered on iOS, left-aligned and stacked hour over minute on Android), and a horizontal "slide to open" track. Dragging the thumb past about 72% of the track, tapping it, or pressing Enter or Space on it unlocks the device with a launch animation into the app. Clicking the device's power key locks it again. The root carries `data-locked="true"` until the first unlock. Web loads straight to the app. Motion respects `prefers-reduced-motion`.

## Negative Logic (Prohibited Paths)

- ❌ Never execute user-edited code via `eval` or require a remote compilation server. Edits are parsed and evaluated by the in-browser engine.
- ❌ Never place the screen's markup in the host document. The screen is loaded only through the sandboxed `srcdoc` frame.
- ❌ Never leak unescaped HTML from `source` or `Node` text fields.
- ❌ Never restore URL-hash sharing or Share, Copy, or Reset controls in the player header.

## Grill Log

- **Q:** Why render the screen in a sandboxed `<iframe sandbox="allow-scripts" srcdoc>` rather than mounting the tree in the documentation page?
  **A:** The iframe isolates styles and script from the documentation page and the editor, so the page's CSS cannot restyle a control and a tree cannot reach the host DOM. It gives each device a real viewport for responsive layout, and it speaks the same `pudu-host` and `pudu-runtime` message contract that a future on-device runtime can implement. _Rejected:_ mounting into a div of the host page, which shares style cascade and global script with the editor.

- **Q:** Why render the device locally instead of streaming frames from a remote device?
  **A:** Local rendering is instant on every keystroke, works offline on static hosting, and has no device queue or per-session cost. The player only needs the tree text and the screen document. _Rejected:_ a remote device farm, which adds latency, a queue, and a network dependency to every edit.

- **Q:** Why build the first paint from `project` and the live editor from the engine?
  **A:** The first paint is present in the HTML before any script runs, so the page has no blank stage. The engine then replaces the tree on each successful pass. _Rejected:_ blank loading spinners that wait on a script.

- **Q:** Why expose a structured engine contract (`getState`, `updateFiles`, `sendCodeChanges`, `addStateListener`, `addLogListener`) on each player root?
  **A:** A clean observable contract separates the editor, diagnostics, console, and device projection, and lets a host page drive the player programmatically. _Rejected:_ ad-hoc DOM event coupling between panes.

- **Q:** Why a local lock screen instead of a remote device launch?
  **A:** A local lock screen is instant, works offline like the rest of the player, and gives an OS feel with a clear moment of "starting the app" and no device queue. _Rejected:_ a remote device session, which adds a queue and a network wait before the first frame.

- **Q:** Why render the screen at the device's logical size and scale it into the bezel, rather than sizing controls for the small bezel?
  **A:** Rendering at logical size and scaling the result gives real-device proportions for free on every platform: fonts, the island or camera, touch targets, and status icons keep their true relative sizes. It also keeps one control stylesheet that matches the platform specifications, with no second set of shrunken values to maintain. _Rejected:_ hand-shrinking each control's dimensions for the bezel, which would drift from the platform specifications and need a separate sheet per scale.

- **Q:** Why does the Native landing show two live devices instead of illustrations?
  **A:** Two live devices prove that one tree renders natively on both platforms, and they use the same player the documentation uses, so the claim is checked on every build rather than drawn. _Rejected:_ static illustrations, which cannot show the tree responding on both platforms and drift from the renderer.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[CHANGELOG]] · [[src/PuduLangFui/Native/Node]] · [[src/PuduLangFui/Native/Primitives]] · [[src/PuduLangFui/Native/Composites]] · [[src/PuduLangFui/Constants/EmulatorAssets]] · [[src/PuduLangFui/Constants/EmulatorEngine]] · [[src/PuduLangFui/Constants/EmulatorIcons]] · [[src/PuduLangFui/Constants/EmulatorRuntime]] · [[src/PuduLangFui/Constants/EmulatorScreen]]
