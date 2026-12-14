---
title: Button
description: Native iOS and Android action button with semantic variants.
---

# Button

<div class="fui-preview"><a href="../previews/native-button.html">Open the interactive Button preview</a></div>

`PuduLangFui.Native.Primitives.button` and `buttonWith` render native platform buttons (`UIButton` on iOS, `Button` on Android) painted with adaptive semantic roles.

## Example

```pudu
import PuduLangFui.Native.Primitives as P

P.card([
  P.button("Primary Action", 1u32),
  P.buttonWith("Delete Account", P.Danger, 2u32)
])
```

## Reference

### `title`

Visible button label text.

| Type | Required | Platforms |
| --- | --- | --- |
| `Str` | Yes | iOS, Android |

### `variant`

Semantic emphasis (`Primary`, `Secondary`, `Muted`, `Danger`) mapped to adaptive light/dark platform roles.

| Type | Default | Platforms |
| --- | --- | --- |
| `Variant` | `Primary` | iOS, Android |

### `tag`

Event tag emitted by `Tapped(tag)` when pressed.

| Type | Required | Platforms |
| --- | --- | --- |
| `UInt32` | Yes | iOS, Android |
