---
title: Pickers & Indicators
description: Native wheel pickers, date pickers, color wells, and page indicators backed by Pudu 0.1.4 controls.
---

# Pickers & Indicators

Native selection and indicator controls map directly to `Std.Mobile.Control` (`Wheel`, `Date`, `Well`, and `Pages`) on iOS and Android.

<div class="fui-preview"><a href="../previews/native-pickers.html">Open Pickers &amp; Indicators player</a></div>

## Constructors

| Function | Control |
| --- | --- |
| `P.wheel(labels, selected, tag)` | Platform wheel / spinner picker selecting one option index. |
| `P.datePicker(mode, value, tag)` | Date, time, or combined picker (`N.Day`, `N.Time`, `N.DayAndTime`). |
| `P.colorWell(color, tag)` | Native color picker well reporting RGBA selection. |
| `P.pageIndicator(total, current, tag)` | Pager dot indicator synchronized with paged views. |
| `C.settingRow(title, detail, control)` | Settings card row pairing copy with a trailing control. |
