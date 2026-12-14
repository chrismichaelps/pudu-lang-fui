---
title: Native Primitives
description: Typed iOS and Android primitives projecting onto PuduLangFui.Native.Node.
---

# Primitives

<div class="fui-preview"><a href="../previews/native-primitives.html">Open the interactive Primitives preview</a></div>

`PuduLangFui.Native.Primitives` provides 30 pure constructors covering typography, actions, inputs, status indicators, and surface containers.

## Variants

`Variant` maps semantic intent to adaptive light/dark platform roles:

| Variant | Role | Usage |
| --- | --- | --- |
| `Primary` | `Accent` | Primary calls to action and active badges. |
| `Secondary` | `Ink` | Standard neutral actions. |
| `Muted` | `Muted` | Supporting labels and low-emphasis controls. |
| `Danger` | `Danger` | Destructive actions and error banners. |

## Typography

### `largeTitle(content: Str) -> Node`

Large screen display heading.

### `heading(content: Str) -> Node`

Primary section or screen title.

### `subhead(content: Str) -> Node`

Compact uppercase section label.

### `text(content: Str) -> Node`

Standard body copy.

### `muted(content: Str) -> Node`

Supporting footnote copy painted with `Muted`.

### `caption(content: Str) -> Node`

Compact caption text painted with `Muted`.

## Actions and Inputs

### `button(title: Str, tag: UInt32) -> Node`

Primary accented button delivering `Tapped(tag)`.

### `buttonWith(title: Str, variant: Variant, tag: UInt32) -> Node`

Button painted with any `Variant`.

### `input(placeholder: Str, value: Str, tag: UInt32) -> Node`

Single-line text field delivering `Changed(tag, text)`.

### `textArea(value: Str, tag: UInt32) -> Node`

Multi-line text editor delivering `Changed(tag, text)`.

### `searchField(hint: Str, value: Str, tag: UInt32) -> Node`

Platform search input delivering `Changed(tag, query)`.

### `toggle(title: Str, on: Bool, tag: UInt32) -> Node`

Boolean switch delivering `Toggled(tag, on)`.

### `slider(low: Int32, high: Int32, step: Int32, value: Int32, tag: UInt32) -> Node`

Bounded numeric slider delivering `Valued(tag, value)`.

### `stepper(low: Int32, high: Int32, step: Int32, value: Int32, tag: UInt32) -> Node`

Incremental numeric stepper delivering `Valued(tag, value)`.

### `segments(labels: Array[Str], selected: UInt32, tag: UInt32) -> Node`

Segmented control delivering `Valued(tag, index)`.

## Status and Media

### `badge(content: Str, variant: Variant) -> Node`

Compact semantic pill on a thin translucent surface.

### `progress(percent: UInt32) -> Node`

Determinate progress bar (`0..100`).

### `spinner(active: Bool) -> Node`

Indeterminate activity indicator.

### `symbol(name: Str) -> Node`

Platform system symbol by name.

### `image(source: Str, tag: UInt32) -> Node`

Bundled or remote image reporting load status on `tag`.

## Containers and Surfaces

### `stack(children: Array[Node]) -> Node`

Vertical layout container.

### `row(children: Array[Node]) -> Node`

Horizontal layout container.

### `card(children: Array[Node]) -> Node`

Regular material surface wrapping a vertical stack.

### `thinSurface(inner: Node) -> Node`

Thin translucent material surface.

### `thickSurface(inner: Node) -> Node`

Opaque elevated material surface.

### `scroll(inner: Node) -> Node`

Vertically scrollable container.

### `refreshable(tag: UInt32, active: Bool, inner: Node) -> Node`

Pull-to-refresh container delivering `Refreshed(tag)`.

### `named(name: Str, inner: Node) -> Node`

Sets an accessible name without adding a layout node.

### `animated(inner: Node) -> Node`

Animates layout and state transitions inside `inner`.

## Text Flow and Scroll Offset

### `clipped(lines: UInt32, inner: Node) -> Node`

Limits `inner` text to `lines` lines, ending the last line with an ellipsis.

### `balanced(inner: Node) -> Node`

Wraps `inner` text across unlimited lines with balanced line breaks.

### `covered(top: UInt32, inner: Node) -> Node`

Hides the top `top` points of a scroll area, such as a header that overlaps the content. On a device, the scroll area is shown uncovered and reported as a gap.

### `flowing(flow: Flow, inner: Node) -> Node`

The general form behind `clipped` and `balanced`, taking a `Flow` record with `lines`, `cut`, and `wrapping`. A `lines` value of 0 is unlimited. The `cut` values `MiddleCut` and `HeadCut` preview as `TailCut` in the browser emulator.
