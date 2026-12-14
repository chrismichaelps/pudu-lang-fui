---
title: Composites and Agent UI
description: Navigation routes, modal sheets, sections, and agent interface elements for mobile.
---

# Composites & Agent UI

<div class="fui-preview"><a href="../previews/native-composites.html">Open the interactive Composites preview</a></div>

`PuduLangFui.Native.Composites` provides navigation routes, modal sheets, layout patterns, and agent interface elements with identical APIs across iOS and Android.

## Example

```pudu
import PuduLangFui.Native.Composites as C
import PuduLangFui.Native.Primitives as P

let chat = C.screen(1u32, "Assistant", P.stack([
  C.agentTurn("Assistant", "Deployment complete."),
  C.reasoningCard("Checks", "All 15 suites passed."),
  C.toolCallRow("build_app", "OK", P.Primary),
  C.promptBar("Ask a follow-up...", "", 10u32, 11u32)
]))

let modal = C.sheet(2u32, P.stack([
  C.header("Confirm", "Publish release to production?"),
  P.buttonWith("Publish", P.Danger, 12u32)
]))
```

## Reference

### Inherited Node Modifiers

All composite `Node` values compose with `named`, `animated`, `scroll`, `refreshable`, `thinSurface`, and `thickSurface`.

### `screen`

Creates a navigation stack `Route` pushed onto the platform navigation controller (`UINavigationController` on iOS, native navigator on Android).

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `id` | `UInt32` | iOS, Android | Stable instance identifier for the route. |
| `title` | `Str` | iOS, Android | Title displayed in the platform navigation bar. |
| `body` | `Node` | iOS, Android | Root content tree rendered inside the screen. |

### `sheet`

Creates a modal page `Sheet` presented over the active navigation stack. Supports swipe-to-dismiss on iOS and hardware back dismissal on Android.

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `id` | `UInt32` | iOS, Android | Unique sheet instance identifier. |
| `body` | `Node` | iOS, Android | Content rendered inside the modal sheet. |

### `header`

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `title` | `Str` | iOS, Android | Primary title styled with `Title`. |
| `subtitle` | `Str` | iOS, Android | Muted supporting line styled with `Footnote`. |

### `section`

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `title` | `Str` | iOS, Android | Section subhead above the card. |
| `body` | `Array[Node]` | iOS, Android | Child controls grouped inside a regular surface card. |

### `banner`

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `title` | `Str` | iOS, Android | Bold headline painted with `tone`. |
| `message` | `Str` | iOS, Android | Muted explanatory detail. |
| `tone` | `Variant` | iOS, Android | Semantic color role (`Primary`, `Secondary`, `Muted`, `Danger`). |

### `emptyState`

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `icon` | `Str` | iOS, Android | Platform symbol name. |
| `title` | `Str` | iOS, Android | Empty-state headline. |
| `detail` | `Str` | iOS, Android | Supporting explanation. |

### `agentTurn`

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `role` | `Str` | iOS, Android | Speaker badge text (e.g. `User`, `Assistant`). |
| `body` | `Str` | iOS, Android | Message content. |

### `reasoningCard`

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `summary` | `Str` | iOS, Android | Short reasoning heading. |
| `detail` | `Str` | iOS, Android | Expanded trace text on a thin translucent surface. |

### `toolCallRow`

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `name` | `Str` | iOS, Android | Tool or operation name. |
| `status` | `Str` | iOS, Android | Compact status badge label. |
| `tone` | `Variant` | iOS, Android | Semantic emphasis for the status badge. |

### `promptBar`

| Parameter | Type | Platforms | Description |
| --- | --- | --- | --- |
| `placeholder` | `Str` | iOS, Android | Input placeholder hint. |
| `draft` | `Str` | iOS, Android | Current input text. |
| `fieldTag` | `UInt32` | iOS, Android | Tag emitted by `Changed(fieldTag, text)`. |
| `sendTag` | `UInt32` | iOS, Android | Tag emitted by `Tapped(sendTag)`. |

## Events

### `Popped(top, destination)`

Emitted when the user pops a `screen` via back swipe (iOS) or hardware/system back (Android).

### `Dismissed(id)`

Emitted when the user dismisses a modal `sheet` via swipe or back gesture.
