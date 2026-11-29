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

Self-contained live interactive browser device player that projects any `[[src/PuduLangFui/Native/Node]]` tree into either a compact device frame or a full split-pane live editor pairing editable `App.pudu` source code (powered by `[[src/PuduLangFui/Constants/EmulatorEngine]]`) with instant iOS, Android, and Web previews, diagnostics, shareable URLs, and a collapsible timestamped Event Console drawer.

## Interface

### Signatures

```pudu
export fn project(node: &N.Node) -> H.Node
export fn frame(title: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
export fn player(title: Str, description: Str, source: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
export fn styles() -> Str
export fn script() -> Str
export fn document(title: Str, defaultPlatform: Platform, node: &N.Node) -> Str
export fn playerDocument(title: Str, description: Str, source: Str, defaultPlatform: Platform, node: &N.Node) -> Str
```

### Linkage

- **Requires:** `[[src/PuduLangFui/Constants/EmulatorAssets]]`, `[[src/PuduLangFui/Constants/EmulatorEngine]]`, `[[src/PuduLangFui/Native/Node]]`, `[[src/PuduLangFui/Utils/Paint]]`

## Algorithm

1. `project` recursively walks `N.Node` and emits semantic HTML elements carrying `data-fui-native`, `data-tag`, and initial state attributes (`data-init`, `data-min`, `data-max`, `data-step`) so controls render immediately before JavaScript runs and remain interactive and resettable.
2. `frame` wraps `project(node)` inside the interactive device bezel (iOS Dynamic Island chassis, Android punch-hole chassis, or clean Web browser viewport), platform/theme switcher bar, and compact event log.
3. `player` renders a responsive split-pane container: a unified header bar (title, description, `iOS` / `Android` / `Web` switcher, Light/Dark toggle, Share, Copy, Reset), a left live-editable `App.pudu` code pane (initial build-time syntax highlighting via `[[src/PuduLangFui/Utils/Paint]]` layered under a synchronized `<textarea data-fui-editor>`, live status badge, inline diagnostic banner, and docked collapsible Event Console drawer), and a right studio preview stage hosting the live device frame.
4. `styles` and `script` re-export `PLAYER_STYLES` from `[[src/PuduLangFui/Constants/EmulatorAssets]]` and `ENGINE_SCRIPT` from `[[src/PuduLangFui/Constants/EmulatorEngine]]`.
5. `document` and `playerDocument` emit complete standalone HTML documents for embedding or direct browser viewing.

## Negative Logic (Prohibited Paths)

- ❌ Never execute user-edited code via `eval` or require a remote compilation server; edits are parsed and evaluated by the sandboxed in-browser Pudu UI expression engine.
- ❌ Never leak unescaped HTML from `source` or `Node` text fields.

## Grill Log

- **Q:** Why combine build-time initial projection (`project` + `Paint.paint`) with an in-browser live engine (`EmulatorEngine`)?
  **A:** First paint is instantaneous with zero layout shift (SSR-ready), while editing `App.pudu` immediately re-evaluates and patches the iOS, Android, or Web device frame in under a millisecond with zero server roundtrips. _Rejected:_ blank loading spinners waiting on a remote bundler.

- **Q:** Why expose a structured `PuduPlayerEngine` state/listener API (`getState`, `updateFiles`, `sendCodeChanges`, `addStateListener`, `addLogListener`) on each player root?
  **A:** A clean observable engine contract decouples editor UI, diagnostics, console logging, and device projection, and allows host documentation sites or embedded wrappers to drive the player programmatically. _Rejected:_ ad-hoc DOM event spaghetti.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[src/PuduLangFui/Native/Node]] · [[src/PuduLangFui/Native/Primitives]] · [[src/PuduLangFui/Native/Composites]] · [[src/PuduLangFui/Constants/EmulatorAssets]] · [[src/PuduLangFui/Constants/EmulatorEngine]]
