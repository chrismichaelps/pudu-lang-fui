---
title: Slider & Segments
description: Bounded sliders, steppers, segmented controls, and progress bars for iOS and Android.
---

# Slider & Segments

<div class="fui-preview"><a href="../previews/native-slider.html">Open the interactive Slider & Segments preview</a></div>

`slider`, `stepper`, `segments`, and `progress` project directly onto native value controls.

## Example

```pudu
import PuduLangFui.Native.Primitives as P

P.stack([
  P.segments(["Day", "Week", "Month"], 1u32, 30u32),
  P.slider(0i32, 100i32, 5i32, 65i32, 31u32),
  P.progress(65u32),
  P.stepper(1i32, 10i32, 1i32, 2i32, 32u32)
])
```

## Reference

### `low`, `high`, `step`, `value`

Inclusive bounds, increment step (clamped to `>= 1`), and current value snapped within bounds.

| Type | Required | Platforms |
| --- | --- | --- |
| `Int32` | Yes | iOS, Android |

### `labels` & `selected`

Option labels and active zero-based index for `segments`.

| Type | Required | Platforms |
| --- | --- | --- |
| `Array[Str]`, `UInt32` | Yes | iOS, Android |

### `tag`

Event tag emitted by `Valued(tag, value)` when adjusted.

| Type | Required | Platforms |
| --- | --- | --- |
| `UInt32` | Yes | iOS, Android |
