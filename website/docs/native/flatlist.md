---
title: FlatList
description: Bounded-window virtualized recycling list for large mobile data sets.
---

# FlatList

<div class="fui-preview"><a href="../previews/native-flatlist.html">Open the interactive FlatList preview</a></div>

`PuduLangFui.Native.Composites.flatList` renders large scrollable lists with bounded memory by materializing only the active window slice around the currently visible index.

## Example

```pudu
import PuduLangFui.Native.Composites as C
import PuduLangFui.Native.Emulator as Emulator

let feed = C.flatList(20u32, 1000u32, 50u32, 20u32, 1u32, |idx: UInt32| (
  "row-{idx}",
  C.listRow(
    &C.ListItem{key: "row-{idx}", title: "Release #{idx}", subtitle: "Verified", badgeText: "Live"},
    100u32 + idx
  )
))

let preview = Emulator.document("FlatList", Emulator.Ios, &feed)
```

## Reference

### Inherited Node Modifiers

Every `Node` returned by `flatList` can be wrapped by standard layout and behavior modifiers from `PuduLangFui.Native.Primitives`: `named`, `animated`, `refreshable`, `thinSurface`, `thickSurface`.

### `tag`

Event tag reported when the visible viewport approaches the edge of the materialized window.

| Type | Required | Platforms |
| --- | --- | --- |
| `UInt32` | Yes | iOS, Android |

### `total`

Total number of logical items in the backing data source. When `0u32`, `flatList` returns an empty `Recycled` window without invoking `renderRow`.

| Type | Required | Platforms |
| --- | --- | --- |
| `UInt32` | Yes | iOS, Android |

### `visible`

First currently visible item index reported by the host's `Reached(tag, first)` event. Used to center the active window via `windowStart`.

| Type | Required | Platforms |
| --- | --- | --- |
| `UInt32` | Yes | iOS, Android |

### `windowSize`

Maximum number of rows materialized in memory at once. Controls the trade-off between scroll headroom and per-commit diff work.

| Type | Default | Platforms |
| --- | --- | --- |
| `UInt32` | Recommended `20u32`–`40u32` | iOS, Android |

### `columns`

Number of equal-width columns (`1u32` for a vertical list, `2u32+` for a grid). Values of `0u32` are clamped to `1u32`.

| Type | Default | Platforms |
| --- | --- | --- |
| `UInt32` | Clamped to `>= 1u32` | iOS, Android |

### `renderRow`

Row builder called only for indices in `[first, min(total, first + windowSize))`. Must return a stable `(key, node)` tuple so the platform reuses cells without rebuilding unchanged rows.

| Type | Required | Platforms |
| --- | --- | --- |
| `fn(UInt32) -> (Str, Node)` | Yes | iOS, Android |

## Methods

### `windowStart`

```pudu
export fn windowStart(visible: UInt32, total: UInt32, size: UInt32) -> UInt32
```

Computes the first index of a window of `size` items placing `visible` one quarter from the start, clamped to `total - size`.

### `listRow`

```pudu
export fn listRow(item: &ListItem, actionTag: UInt32) -> Node
```

Renders a standard elevated row with `title`, `subtitle`, optional `badgeText`, and an action button emitting `Tapped(actionTag)`.

## Events

### `Reached(tag, first)`

Emitted by iOS (`UICollectionView`) and Android (`RecyclerView`) when the user scrolls near either edge of the materialized window. Pass `first` back as `visible` on the next render to slide the window seamlessly.
