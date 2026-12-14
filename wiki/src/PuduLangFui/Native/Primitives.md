---
type: module
path: "@root/src/PuduLangFui/Native/Primitives.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, native, mobile]
aliases: [PuduLangFui.Native.Primitives]
---

# PuduLangFui.Native.Primitives

## Purpose

Typed native mobile UI primitives projecting onto `PuduLangFui.Native.Node`.

## Interface

### Signatures

```pudu
export fn roleOf(variant: Variant) -> N.Role
export fn largeTitle(content: Str) -> N.Node
export fn heading(content: Str) -> N.Node
export fn subhead(content: Str) -> N.Node
export fn text(content: Str) -> N.Node
export fn muted(content: Str) -> N.Node
export fn caption(content: Str) -> N.Node
export fn button(title: Str, tag: UInt32) -> N.Node
export fn buttonWith(title: Str, variant: Variant, tag: UInt32) -> N.Node
export fn input(placeholder: Str, value: Str, tag: UInt32) -> N.Node
export fn textArea(value: Str, tag: UInt32) -> N.Node
export fn searchField(hint: Str, value: Str, tag: UInt32) -> N.Node
export fn toggle(title: Str, on: Bool, tag: UInt32) -> N.Node
export fn slider(low: Int32, high: Int32, step: Int32, value: Int32, tag: UInt32) -> N.Node
export fn stepper(low: Int32, high: Int32, step: Int32, value: Int32, tag: UInt32) -> N.Node
export fn segments(labels: Array[Str], selected: UInt32, tag: UInt32) -> N.Node
export fn badge(content: Str, variant: Variant) -> N.Node
export fn progress(percent: UInt32) -> N.Node
export fn spinner(active: Bool) -> N.Node
export fn symbol(name: Str) -> N.Node
export fn image(source: Str, tag: UInt32) -> N.Node
export fn stack(children: Array[N.Node]) -> N.Node
export fn row(children: Array[N.Node]) -> N.Node
export fn card(children: Array[N.Node]) -> N.Node
export fn thinSurface(inner: N.Node) -> N.Node
export fn thickSurface(inner: N.Node) -> N.Node
export fn scroll(inner: N.Node) -> N.Node
export fn refreshable(tag: UInt32, active: Bool, inner: N.Node) -> N.Node
export fn named(name: Str, inner: N.Node) -> N.Node
export fn animated(inner: N.Node) -> N.Node
export fn box(background: Str, radius: UInt32, padding: UInt32, inner: N.Node) -> N.Node
export fn toast(message: Str, variant: Variant) -> N.Node
export fn opacity(percent: UInt32, inner: N.Node) -> N.Node
export fn canvas(width: UInt32, height: UInt32, label: Str) -> N.Node
export fn headline(content: Str) -> N.Node
export fn wheel(labels: Array[Str], selected: UInt32, tag: UInt32) -> N.Node
export fn datePicker(mode: N.DateMode, value: Str, tag: UInt32) -> N.Node
export fn pageIndicator(total: UInt32, current: UInt32, tag: UInt32) -> N.Node
export fn colorWell(color: Str, tag: UInt32) -> N.Node
export fn webView(url: Str, tag: UInt32) -> N.Node
export fn video(source: Str, playing: Bool, looping: Bool, tag: UInt32) -> N.Node
export fn divider() -> N.Node
export fn bottomSheet(title: Str, detent: N.SheetDetent, open: Bool, dismissTag: UInt32, body: N.Node) -> N.Node
export fn clipped(lines: UInt32, inner: N.Node) -> N.Node
export fn flowing(flow: N.Flow, inner: N.Node) -> N.Node
export fn balanced(inner: N.Node) -> N.Node
export fn covered(top: UInt32, inner: N.Node) -> N.Node
```

## Algorithm

Pure constructors wrapping semantic `Role`, `TextStyle`, and `Material` wrappers over `PuduLangFui.Native.Node`.

`clipped` is `flowing` with a tail ellipsis and no wrapping choice. `balanced` is `flowing` with unlimited lines and balanced breaks. `covered` is the `Covered` constructor under its primitive name. The projection to the host view tree is in `[[src/PuduLangFui/Native/Device]]`.

## Grill Log

- **Q:** Why use semantic variants instead of raw hex colors?
  **A:** Semantic roles (`Accent`, `Ink`, `Muted`, `Danger`) adapt automatically to iOS and Android light and dark modes. _Rejected:_ hard-coded RGB colors per component.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[CHANGELOG]] · [[src/PuduLangFui/Native/Node]] · [[src/PuduLangFui/Native/Composites]] · [[src/PuduLangFui/Native/Device]]
