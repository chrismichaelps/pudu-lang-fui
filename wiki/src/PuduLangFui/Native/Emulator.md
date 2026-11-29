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

Self-contained browser device player that projects any `[[src/PuduLangFui/Native/Node]]` tree into either a standalone phone frame or a full split-pane interactive player pairing syntax-highlighted `App.pudu` source code with live iOS, Android, and Web previews, light/dark mode switching, stateful controls, and a collapsible timestamped Event Console drawer.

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

- **Requires:** `[[src/PuduLangFui/Constants/EmulatorAssets]]`, `[[src/PuduLangFui/Native/Node]]`, `[[src/PuduLangFui/Utils/Paint]]`

## Algorithm

1. `project` recursively walks `N.Node` and emits semantic HTML elements carrying `data-fui-native`, `data-tag`, and initial state attributes (`data-init`, `data-min`, `data-max`, `data-step`) so controls stay interactive and resettable in the browser.
2. `frame` wraps `project(node)` inside the interactive device bezel (iOS Dynamic Island chassis, Android punch-hole chassis, or clean Web browser viewport), platform/theme switcher bar, and compact event log.
3. `player` renders a responsive split-pane container: a unified header bar (title, description, `iOS` / `Android` / `Web` switcher, Light/Dark toggle, Copy Code, Reset), a left code pane with build-time syntax highlighting via `[[src/PuduLangFui/Utils/Paint]]` and line numbers plus a docked collapsible Event Console drawer, and a right studio preview stage hosting the live device frame.
4. `styles` and `script` re-export `PLAYER_STYLES` and `PLAYER_SCRIPT` from `[[src/PuduLangFui/Constants/EmulatorAssets]]`.
5. `document` and `playerDocument` emit complete standalone HTML documents for embedding or direct browser viewing.

## Negative Logic (Prohibited Paths)

- ❌ Never execute user-supplied code via `eval` or require a remote compilation server; the preview projects directly from the typed `Native.Node` tree.
- ❌ Never leak unescaped HTML from `source` or `Node` text fields.

## Grill Log

- **Q:** Why render `Native.Node` directly to an interactive HTML device player instead of requiring an external cloud simulator?
  **A:** Documentation pages load instantaneously on static hosting, work offline, require zero build-server infrastructure, and always stay synchronized with the exact mobile tree written in Pudu. _Rejected:_ relying on external hosted preview services.

- **Q:** Why keep both `frame`/`document` and add `player`/`playerDocument` instead of replacing `frame` in place?
  **A:** Existing callers and standalone examples using `frame` or `document` remain 100% source-compatible while documentation previews upgrade cleanly to the split-pane `playerDocument` with `App.pudu` source and the Event Console drawer. _Rejected:_ breaking the existing 3-argument `document` signature.

- **Q:** How should Pudu source code be highlighted inside the split-pane code viewer?
  **A:** Highlight at build time with `PuduLangFui.Utils.Paint.paint("pudu", source)` and render line numbers in CSS/HTML so zero syntax-highlighting JavaScript is shipped to the browser. _Rejected:_ shipping a heavy client-side code editor bundle.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[src/PuduLangFui/Native/Node]] · [[src/PuduLangFui/Native/Primitives]] · [[src/PuduLangFui/Native/Composites]] · [[src/PuduLangFui/Constants/EmulatorAssets]]
