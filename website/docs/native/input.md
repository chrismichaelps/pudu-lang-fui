---
title: Input & Search
description: Native single-line fields, multi-line text areas, and search bars for iOS and Android.
---

# Input & Search

<div class="fui-preview"><a href="../previews/native-input.html">Open the interactive Input preview</a></div>

`input`, `textArea`, and `searchField` project onto native platform text controls with full keyboard-mode and accessibility support.

## Example

```pudu
import PuduLangFui.Native.Primitives as P

P.card([
  P.searchField("Search components...", "", 10u32),
  P.input("Full name", "Alex Rivera", 11u32),
  P.textArea("Notes synced natively.", 12u32)
])
```

## Reference

### `placeholder`

Hint text shown when the field is empty.

| Type | Required | Platforms |
| --- | --- | --- |
| `Str` | Yes | iOS, Android |

### `value`

Current text displayed in the field.

| Type | Required | Platforms |
| --- | --- | --- |
| `Str` | Yes | iOS, Android |

### `tag`

Event tag emitted by `Changed(tag, text)` as the user types.

| Type | Required | Platforms |
| --- | --- | --- |
| `UInt32` | Yes | iOS, Android |
