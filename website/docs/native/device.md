---
title: On a Device
description: Projects one PuduLangFui.Native tree onto the iOS and Android host view tree.
---

# On a Device

`PuduLangFui.Native.Device` projects a `Native.Node` tree onto `Std.Mobile.View`, the view tree the iOS and Android hosts show. The same tree that runs in the browser emulator runs on a phone, and the event tags stay the same, so a program handles them identically in both places.

## Run a tree on a phone

```pudu
import PuduLangFui.Native.Device as Device
import PuduLangFui.Native.Primitives as P
import Std.Mobile.App as App
import Std.Mobile.View as View

fn render(count: &Int) -> View.View {
  Device.view(&P.stack([P.heading("Count {*count}"), P.button("Add", 1u32)]))
}

fn handle(count: Int, event: View.Event) -> Int {
  match event {
    case View.Tapped(1u32) => count + 1
    case _ => count
  }
}

fn main() -> () { App.run(0, render, handle) }
```

A project that uses `Native.Device` adds these two lines to its own `pudu.toml`, because the `Std.Mobile` modules it relies on may change:

```toml
[unstable]
features = ["mobile"]
```

Build the app for each host:

```text
pudu build App.pudu --native --target ios-simulator-arm64 --app
pudu build App.pudu --native --target android-arm64 --app
```

## Dates and progress

A date picker's text is read on the clock of the device's zone, so the moment a picker shows is the moment the device shows. `Device.dated` gives the text a picker of a mode takes for the seconds a `View.Dated` event reports. Store that text back in the tree:

```pudu
import PuduLangFui.Native.Device as Device
import PuduLangFui.Native.Node as N
import Std.Mobile.View as View

fn handle(held: Held, event: View.Event) -> Held {
  match event {
    case View.Dated(5u32, seconds) => Held{..held, day: Device.dated(N.Day, seconds)}
    case _ => held
  }
}
```

A progress node sends its percent in thousandths, so `N.Progress(42)` reaches the platform as `420`.

## Gaps

Some nodes have no equivalent on the platform view. Each one degrades to the closest view, and `Device.gaps` lists each kind once, in the order it first appears.

| Gap | Node | What the device shows |
| --- | --- | --- |
| `Backdrop` | `Box` | Content without background, radius, or padding. |
| `Overlay` | `Toast` | The toast in place, not floating. |
| `Fading` | `Opacity` below 100 | Opaque content. |
| `Drawing` | `Canvas` | The canvas caption. |
| `Panel` | `BottomSheet` | An open sheet in place on a thick surface with a Done button. A closed sheet shows nothing. |
| `TextFlow` | `Flowing` | The text, unlimited in lines. |
| `Covering` | `Covered` | The scroll area, uncovered. |
| `Moment` | Unreadable date | The epoch. |
| `Tint` | Color that is not hexadecimal | Opaque black. |

A degraded screen still works. Check `Device.gaps` in a test when a missing decoration matters to the program.
