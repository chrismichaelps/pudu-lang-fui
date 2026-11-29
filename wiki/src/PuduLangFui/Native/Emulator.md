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

Self-contained browser device emulator that projects any `PuduLangFui.Native.Node` tree into an interactive phone preview with live iOS and Android presentation switching, light/dark mode toggle, and a live event inspector.

## Interface

### Signatures

```pudu
export fn project(node: &N.Node) -> H.Node
export fn frame(title: Str, defaultPlatform: Platform, node: &N.Node) -> H.Node
export fn styles() -> Str
export fn script() -> Str
export fn document(title: Str, defaultPlatform: Platform, node: &N.Node) -> Str
```

## Algorithm

Recursively walks `N.Node` and emits semantic HTML elements with `data-fui-native` attributes and `data-tag` metadata, paired with dual-platform CSS variables and a minimal client script for live interaction.

## Grill Log

- **Q:** Why render `Native.Node` directly to an interactive HTML device frame instead of requiring an external cloud simulator?
  **A:** Documentation pages load instantaneously on static hosting, work offline, and always stay synchronized with the exact mobile tree written in Pudu. _Rejected:_ relying on external hosted preview services.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[src/PuduLangFui/Native/Node]] · [[src/PuduLangFui/Native/Primitives]] · [[src/PuduLangFui/Native/Composites]]
