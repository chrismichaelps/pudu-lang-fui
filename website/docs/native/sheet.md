---
title: Bottom Sheet
description: Modal bottom sheet with grabber handle, resting detents, and typed dismiss events.
---

# Bottom Sheet

`BottomSheet` presents contextual controls from the bottom edge of a mobile screen with a platform grabber handle, resting detent (`N.Compact`, `N.Medium`, or `N.Large`), and a typed dismiss event tag.

<div class="fui-preview"><a href="../previews/native-sheet.html">Open Bottom Sheet player</a></div>

## Constructors

| Function | Role |
| --- | --- |
| `P.bottomSheet(title, detent, open, dismissTag, body)` | Low-level bottom sheet primitive wrapping a single body `N.Node`. |
| `C.bottomSheet(title, detent, open, dismissTag, items)` | Composite convenience wrapper stacking `items` inside the sheet. |
| `C.sheet(id, body)` | Route-level `N.Sheet` presentation descriptor. |
