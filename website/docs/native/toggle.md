---
title: Toggle
description: Native iOS pill switch and Android toggle control.
---

# Toggle

<div class="fui-preview"><a href="../previews/native-toggle.html">Open the interactive Toggle preview</a></div>

`PuduLangFui.Native.Primitives.toggle` renders a labeled boolean switch (`UISwitch` on iOS, `Switch` on Android).

## Example

```pudu
import PuduLangFui.Native.Primitives as P

P.card([
  P.toggle("Push Notifications", true, 20u32),
  P.toggle("Reduce Motion", false, 21u32)
])
```

## Reference

### `title`

Accessible label paired with the switch.

| Type | Required | Platforms |
| --- | --- | --- |
| `Str` | Yes | iOS, Android |

### `on`

Current boolean state of the switch.

| Type | Required | Platforms |
| --- | --- | --- |
| `Bool` | Yes | iOS, Android |

### `tag`

Event tag emitted by `Toggled(tag, on)` when flipped.

| Type | Required | Platforms |
| --- | --- | --- |
| `UInt32` | Yes | iOS, Android |
