---
title: Desktop Applications Overview
description: Build cross-platform desktop applications with Foundation UI, HTML, CSS, and compiled native Pudu via Std.Desktop.
---

# Desktop

<div class="fui-native-hero">
<p class="fui-native-eyebrow"><span>Foundation UI</span><span class="fui-native-dot" aria-hidden="true"></span><span>Desktop</span><span class="fui-release-tag">0.1.4</span></p>
<p class="fui-native-title">Build cross-platform desktop apps<br>with Pudu, HTML, and CSS.</p>
<p class="fui-native-lede">Combine Foundation UI web interfaces with a compiled native Pudu backend, capability-gated IPC, and system-native windows on macOS, Windows, and Linux.</p>
<p class="fui-native-actions"><a class="fui-native-button is-primary" href="getting-started.html">Get started</a><a class="fui-native-button" href="ipc-capabilities.html">IPC &amp; Capabilities</a></p>
<div class="fui-native-lineup fui-desktop-lineup" aria-hidden="true">
<figure class="fui-native-device is-desktop is-macos"><span class="fui-native-chrome"><i></i><i></i><i></i></span><span class="fui-native-screen"></span><span class="fui-desktop-stand"></span><figcaption><span class="fui-desktop-glyph"></span>macOS</figcaption></figure>
<figure class="fui-native-device is-desktop is-windows"><span class="fui-native-chrome"><i></i><i></i><i></i></span><span class="fui-native-screen"></span><span class="fui-desktop-stand"></span><figcaption><span class="fui-desktop-glyph"></span>Windows</figcaption></figure>
<figure class="fui-native-device is-desktop is-linux"><span class="fui-native-chrome"><i></i><i></i><i></i></span><span class="fui-native-screen"></span><span class="fui-desktop-stand"></span><figcaption><span class="fui-desktop-glyph"></span>Linux</figcaption></figure>
</div>
</div>

## One codebase. Native desktop everywhere.

Your interface renders with standard HTML, CSS, and Foundation UI components inside the operating system's WebView, while application logic, file I/O, credentials, and OS integrations run in compiled native Pudu through `Std.Desktop.App`.

```pudu
module Main

import Std.Desktop.App as App
import Std.Desktop.Capability as Capability
import Std.Desktop.Ipc as Ipc
import Std.Desktop.Shape as Shape
import Std.Json as Json

type Draft = { title: Str, body: Str } derives Json.Decode, Shape.Describe
type Note = { title: Str, body: Str, words: Int } derives Json.Encode, Shape.Describe

fn save(draft: Draft, call: &Ipc.Call) -> Result[Note, Ipc.Failure] {
  if draft.title.trim().isEmpty() { return Err(Ipc.failed("a note needs a title")) }

  let words = draft.body.split(" ").filter(|w: Str| !w.isEmpty()).length()

  Ok(Note{title: draft.title.trim(), body: draft.body, words: words})
}

fn main() -> Result[(), Str] {
  let commands = match Ipc.registry(&[Ipc.command("save", save)], &[Ipc.event[Note]("saved")]) {
    case Ok(found) => found
    case Err(problem) => { return Err(Ipc.explain(&problem)) }
  }
  let granted = Capability.Capability {
    ..Capability.capability("main"),
    views: ["main"],
    allow: [Capability.permit("save")],
    deny: ["admin:*"]
  }
  let grants = match Capability.combine(&[granted]) {
    case Ok(found) => found
    case Err(problem) => { return Err(Capability.explain(&problem)) }
  }
  let shell = App.WindowPlan {
    ..App.windowPlan("main", "Notes", 960, 640),
    views: [App.viewPlan("main", "index.html")]
  }
  let app = App.App{..App.newApp("Notes", &commands, &grants), windows: [shell]}

  match App.run(&app) {
    case Ok(_) => Ok(())
    case Err(problem) => Err(App.explain(&problem))
  }
}
```

## Core capabilities

<div class="fui-desktop-pillars">
<div class="fui-native-feature"><p class="fui-native-feature-title">Web UI + Native Pudu</p><p>Build rich interfaces with Foundation UI components and design tokens while heavy work runs natively in compiled Pudu with zero bundled browser runtime.</p></div>
<div class="fui-native-feature"><p class="fui-native-feature-title">Cross-platform targets</p><p>Ship one application across macOS, Windows, and Linux using native WebViews and platform packaging from <code>Std.Desktop.Bundle</code>.</p></div>
<div class="fui-native-feature"><p class="fui-native-feature-title">Capability-gated IPC</p><p>Every command, stream, and raw binary handler is verified against explicit <code>Capability.Grants</code> scoped per view label and origin.</p></div>
<div class="fui-native-feature"><p class="fui-native-feature-title">Native OS chrome</p><p>Attach native menu bars, system tray icons, global shortcuts, file dialogs, notifications, clipboard access, and OS keychain secrets.</p></div>
<div class="fui-native-feature"><p class="fui-native-feature-title">Window control &amp; vibrancy</p><p>Configure titlebars, macOS and Windows vibrancy materials, multi-view frames, always-on-top state, and remembered window placement.</p></div>
<div class="fui-native-feature"><p class="fui-native-feature-title">Built-in updates &amp; dev loop</p><p>Run with live asset rescanning via <code>PUDU_DESKTOP_DEV=1</code>, toggle DevTools programmatically, and distribute signed update archives.</p></div>
</div>

## Standard library modules

| Module | Responsibility |
| --- | --- |
| `Std.Desktop.App` | Application lifecycle, `WindowPlan`, `ViewPlan`, asset loading, and the main event loop. |
| `Std.Desktop.Ipc` | Typed JSON commands, streaming progress commands (`Ipc.streamCommand`), raw bytes, and events. |
| `Std.Desktop.Capability` | Per-view, per-origin allow/deny rules and scoped permissions. |
| `Std.Desktop.Window` | Window actions, titlebar modes (`Visible`, `Transparent`, `Overlay`), and vibrancy materials. |
| `Std.Desktop.Native` | Native menu bars (`menuBar`), open/save file dialogs, message sheets, and custom surfaces. |
| `Std.Desktop.Tray` | System tray creation, titles, tooltips, icons, and context menus. |
| `Std.Desktop.Shortcut` | Global keyboard chord normalization and registration. |
| `Std.Desktop.System` | OS notifications, clipboard read/write, display queries, power events, and external URLs. |
| `Std.Desktop.Storage` &amp; `Std.Desktop.Vault` | Local plain storage and OS keychain/credential-manager secret storage. |
| `Std.Desktop.Bundle` &amp; `Std.Desktop.Update` | Cross-platform desktop installers, app bundles, and update archives. |
