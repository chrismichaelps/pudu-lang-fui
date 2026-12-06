---
type: module
path: "@root/src/PuduLangFui/Native/Composites.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, native, mobile]
aliases: [PuduLangFui.Native.Composites]
---

# PuduLangFui.Native.Composites

## Purpose

Higher-level mobile composites, virtualized lists, navigation routes, sheets, and agent interface patterns built on `PuduLangFui.Native.Primitives`.

## Interface

### Signatures

```pudu
export fn flatList(tag: UInt32, total: UInt32, visible: UInt32, windowSize: UInt32, columns: UInt32, renderRow: fn(UInt32) -> (Str, N.Node)) -> N.Node
export fn listRow(item: &ListItem, actionTag: UInt32) -> N.Node
export fn section(title: Str, body: Array[N.Node]) -> N.Node
export fn header(title: Str, subtitle: Str) -> N.Node
export fn emptyState(icon: Str, title: Str, detail: Str) -> N.Node
export fn banner(title: Str, message: Str, tone: P.Variant) -> N.Node
export fn screen(id: UInt32, title: Str, body: N.Node) -> N.Route
export fn sheet(id: UInt32, body: N.Node) -> N.Sheet
export fn agentTurn(role: Str, body: Str) -> N.Node
export fn reasoningCard(summary: Str, detail: Str) -> N.Node
export fn toolCallRow(name: Str, status: Str, tone: P.Variant) -> N.Node
export fn promptBar(placeholder: Str, draft: Str, fieldTag: UInt32, sendTag: UInt32) -> N.Node
export fn settingRow(title: Str, detail: Str, control: N.Node) -> N.Node
export fn metricCard(label: Str, value: Str, delta: Str, tone: P.Variant) -> N.Node
export fn actionSheet(title: Str, message: Str, actions: Array[(Str, P.Variant, UInt32)]) -> N.Node
export fn tabBar(tabs: Array[Str], selected: UInt32, tag: UInt32) -> N.Node
export fn mediaCard(title: Str, subtitle: Str, source: Str, tag: UInt32) -> N.Node
export fn bottomSheet(title: Str, detent: N.SheetDetent, open: Bool, dismissTag: UInt32, items: Array[N.Node]) -> N.Node
```

## Algorithm

`flatList` computes `first = N.windowStart(visible, total, windowSize)` and materializes only the active window slice, bounding memory and render cost for large lists.

## Grill Log

- **Q:** How does `flatList` handle empty lists or zero columns?
  **A:** Returns a `N.Recycled` window with an empty `rows` array and clamps `columns` to at least `1u32`. _Rejected:_ panicking on empty data.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[src/PuduLangFui/Native/Node]] · [[src/PuduLangFui/Native/Primitives]]
