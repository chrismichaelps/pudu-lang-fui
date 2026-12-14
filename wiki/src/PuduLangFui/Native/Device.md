---
type: module
path: "@root/src/PuduLangFui/Native/Device.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, native, mobile, device]
aliases: [PuduLangFui.Native.Device]
---

# PuduLangFui.Native.Device

## Purpose

Projects a `[[src/PuduLangFui/Native/Node]]` tree onto `Std.Mobile.View`, the view tree the iOS and Android hosts show. The projection is pure: it builds a value and performs no rendering. Applications pass the result of `view` from their render function to `Std.Mobile.App.run`.

## Interface

### Signatures

```pudu
export type Gap = Backdrop | Overlay | Fading | Drawing | Panel | TextFlow | Covering | Moment | Tint
export fn view(node: &N.Node) -> View.View
export fn gaps(node: &N.Node) -> Array[Gap]
export fn explain(gap: Gap) -> Str
export fn dated(mode: N.DateMode, seconds: Int64) -> Str
```

### Linkage

- **Requires:** `[[src/PuduLangFui/Native/Node]]`, `Std.Mobile.View`

## Algorithm

1. `view` walks the node tree and returns the matching `Std.Mobile.View` value. Event tags are kept unchanged, so a program handles the same tags in the emulator and on a device.
2. Text styles, roles, materials, and date modes translate through const tables. A source starting with `http://` or `https://` is remote; any other source is a bundled asset.
3. A date picker's text is read on a clock in the device's zone, converted to seconds since the epoch. The zone offset is read at the instant and again at the corrected instant, so a clock change between the two keeps the hour the text names. `dated` formats a `View.Dated` event's seconds back into the text the picker of the same mode takes, on the same zone clock. Colors are `#rgb`, `#rrggbb`, or `#rrggbbaa`, converted to packed RGBA.
4. Progress percent reaches the platform in thousandths (percent x 10).
5. Nodes the platform view cannot hold degrade to the closest view. Each degradation is recorded as a gap.
6. `gaps` returns the gaps the tree produces, each listed once, in first-seen order.
7. `explain` returns one sentence per gap from a const table.

| Node | Degraded to | Gap |
| --- | --- | --- |
| `Box` | Content without background, radius, or padding | `Backdrop` |
| `Toast` | Shown in place | `Overlay` |
| `Opacity` below 100 | Opaque | `Fading` |
| `Canvas` | Its caption | `Drawing` |
| Open `BottomSheet` | In place on a thick surface, with a Done button carrying the dismiss tag | `Panel` |
| Closed `BottomSheet` | Nothing | `Panel` |
| `Flowing` | Text shown unlimited | `TextFlow` |
| `Covered` | Scroll area shown uncovered | `Covering` |
| Unreadable date | Epoch | `Moment` |
| Color that is not hexadecimal | Opaque black | `Tint` |

## Grill Log

- **Q:** Why are gaps a value rather than a failure?
  **A:** A screen that loses a decoration still works. A failure would stop the whole screen for a missing shadow or a clipped line. Returning gaps lets the program or its tests decide whether a loss matters. _Rejected:_ raising an error on the first unsupported node, which makes every degraded screen unrenderable.

- **Q:** Why are `Flowing` and `Covered` gaps rather than mapped views?
  **A:** The published standard library 0.1.4, which this package checks against, has no views for line-limited text or for a scroll area with a covered top. The mapping moves to real views when the language floor rises. _Rejected:_ depending on unreleased stdlib views, which would break the package's check on the published compiler.

- **Q:** Why is a date read on the device's zone rather than UTC?
  **A:** A platform picker shows its moment in the device's zone. Reading the text as UTC shifts the moment by the zone offset, so the picker and the stored value disagree. The offset is read at the instant and again beside the answer, so a clock change between the two keeps the named hour. _Rejected:_ UTC reads, which show a different hour from the one the user picked.

- **Q:** Why does `dated` exist when `view` already reads dates?
  **A:** A picker reports its moment as seconds in a `View.Dated` event, and the program stores that moment back as text. Formatting it here, with the same mode's pattern and the device's zone, gives the program the exact text the picker takes, so the value round-trips without a shift. _Rejected:_ asking the program to format seconds itself, which repeats the zone rule in every app.

- **Q:** Why is the projection separate from the runner?
  **A:** Applications run `Std.Mobile.App.run` with `Device.view` in their render function. The package stays pure: it builds values for the host to show and never starts a host itself. _Rejected:_ a runner inside this module, which would tie every consumer to one host entry point.

## Referenced by

[[src/PuduLangFui/Native/_MOC]] · [[CHANGELOG]] · [[src/PuduLangFui/Native/Node]] · [[src/PuduLangFui/Native/Primitives]]
