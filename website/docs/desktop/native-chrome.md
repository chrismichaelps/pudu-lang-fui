---
title: Native Chrome & System
description: Native menu bars, window vibrancy, system tray, global shortcuts, notifications, clipboard, and OS keychain.
---

# Native Chrome & System

`Std.Desktop` exposes operating system primitives as pure command values executed by the desktop host loop.

## Menus and file dialogs

Build application menu bars with `Std.Desktop.Native`:

```pudu
import Std.Desktop.Native as Native

let menu = Native.menuBar(&[
  Native.Submenu("File", [
    Native.Item("new", "New Note", "CmdOrCtrl+N"),
    Native.Divider,
    Native.Item("quit", "Quit", "CmdOrCtrl+Q")
  ])
])
```

Open native file pickers and dialogs with `Native.openFiles`, `Native.saveFile`, and `Native.message`.

## Window vibrancy, tray, and shortcuts

- **Vibrancy & chrome** (`Std.Desktop.Window`): apply `TitleBar` (`Visible`, `Transparent`, `Overlay`) and `Vibrancy` (`Sidebar`, `Hud`, `Popover`, `Mica`, `Acrylic`, `Tabbed`).
- **System tray** (`Std.Desktop.Tray`): create persistent tray items with `Tray.tray`, `Tray.create`, `Tray.setTitle`, `Tray.setIcon`, and `Tray.setMenu`.
- **Global shortcuts** (`Std.Desktop.Shortcut`): register system-wide chords with `Shortcut.register("CmdOrCtrl+Shift+Space")`.
- **System & secrets** (`Std.Desktop.System`, `Std.Desktop.Vault`, `Std.Desktop.Storage`): send OS notifications (`System.notify`), read/write the clipboard, and store credentials in the OS keychain (`Vault.store`, `Vault.read`).
