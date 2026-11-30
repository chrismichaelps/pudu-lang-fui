---
title: Native Mobile Overview
description: Typed iOS and Android UI components and an interactive iOS, Android, and Web device player in pure Pudu.
---

# Native Mobile

<div class="fui-native-hero">
<p class="fui-native-eyebrow"><span>Foundation UI</span><span class="fui-native-dot" aria-hidden="true"></span><span>Native</span><span class="fui-release-tag">0.1.4</span></p>
<p class="fui-native-title">One Pudu interface.<br>Native on iOS and Android.</p>
<p class="fui-native-lede">Typed components that become real platform controls on every device, and run live in your browser while you write them.</p>
<p class="fui-native-actions"><a class="fui-native-button is-primary" href="primitives.html">Get started</a><a class="fui-native-button" href="button.html">Browse components</a></p>
<div class="fui-native-lineup" aria-hidden="true">
<figure class="fui-native-device is-browser"><span class="fui-native-chrome"><i></i><i></i><i></i></span><span class="fui-native-screen"><b class="is-wide"></b><b></b><b></b><b class="is-short"></b></span><figcaption><span class="fui-native-glyph"></span>Web</figcaption></figure>
<figure class="fui-native-device is-phone is-ios"><span class="fui-native-notch"></span><span class="fui-native-screen"><b class="is-title"></b><b></b><b></b><b class="is-tall"></b></span><figcaption><span class="fui-native-glyph"></span>iOS</figcaption></figure>
<figure class="fui-native-device is-phone is-android"><span class="fui-native-notch"></span><span class="fui-native-screen"><b class="is-title"></b><b></b><b class="is-tall"></b><b></b></span><figcaption><span class="fui-native-glyph"></span>Android</figcaption></figure>
<figure class="fui-native-device is-tablet"><span class="fui-native-screen"><b class="is-wide"></b><b></b><b></b><b></b><b></b><b class="is-short"></b></span><figcaption><span class="fui-native-glyph"></span>Tablet</figcaption></figure>
</div>
</div>

## Write it once. Ship it on both.

One `Native.Node` tree, two platforms. The same code below runs as an iOS screen and an Android screen at the same time, each with its own platform conventions for type, spacing, and controls.

```pudu
import PuduLangFui.Native.Composites as C
import PuduLangFui.Native.Primitives as P

fn view() -> N.Node {
  P.stack([
    C.header("Hello, Pudu", "One tree. Two native platforms."),
    P.card([
      P.toggle("Notifications", true, 1u32),
      P.segments(["Day", "Week", "Month"], 1u32, 2u32),
      P.button("Get started", 3u32)
    ])
  ])
}
```

<div class="fui-preview"><a href="../previews/native-showcase.html">Open the iOS and Android showcase</a></div>

<div class="fui-native-features">
<div class="fui-native-feature"><p class="fui-native-feature-title">Real platform controls</p><p>Every node becomes the control the platform ships, not a drawing of one: switches, segmented controls, lists, and sheets behave the way people expect on each device.</p></div>
<div class="fui-native-feature"><p class="fui-native-feature-title">Typed from end to end</p><p>Props, design roles, and events are checked by the Pudu compiler. A tag you tap comes back as a typed event, so screens and their handlers cannot drift apart.</p></div>
<div class="fui-native-feature"><p class="fui-native-feature-title">Live in the browser</p><p>Every page runs its example in a device player on iOS, Android, or Web. Edit the source and the screen changes as you type.</p></div>
</div>

`PuduLangFui.Native` brings the same typed props, semantic design roles, and zero-runtime philosophy to native iOS and Android applications.

## Architecture

Every component returns a pure `PuduLangFui.Native.Node.Node` value:

- **On device**, the tree projects 1-to-1 onto native platform controls through `Std.Mobile.View` with zero virtual-machine overhead.
- **In documentation**, `PuduLangFui.Native.Emulator` renders the exact same tree inside an interactive iOS, Android, or Web device player directly in the browser.

## Modules

| Module | Role |
| --- | --- |
| `PuduLangFui.Native.Node` | Pure mobile UI node model and `windowStart` virtualization math. |
| `PuduLangFui.Native.Primitives` | 30 typed mobile primitives (typography, buttons, inputs, toggles, sliders, surfaces). |
| `PuduLangFui.Native.Composites` | Virtualized `flatList`, sections, headers, navigation routes/sheets, and agent elements. |
| `PuduLangFui.Native.Emulator` | Interactive iOS, Android, and Web device player with a live source editor, light/dark appearance, and an Events console. |

## Quick Example

```pudu
import PuduLangFui.Native.Composites as C
import PuduLangFui.Native.Emulator as Emulator
import PuduLangFui.Native.Primitives as P

let ui = P.stack([
  C.header("Inbox", "Native iOS & Android"),
  P.button("Compose", 1u32),
  P.toggle("Notifications", true, 2u32)
])

let html = Emulator.document("Inbox", Emulator.Ios, &ui)
```
