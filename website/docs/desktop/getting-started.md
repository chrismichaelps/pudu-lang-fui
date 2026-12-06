---
title: App & Windows
description: Configure Std.Desktop.App, WindowPlan, ViewPlan, and development mode.
---

# App & Windows

Every desktop application starts with an `App.App` record built from `App.newApp(name, &commands, &grants)`. Its `name` also serves as the stable logical storage namespace for window placement and local state.

## Window and view plans

Declare windows and WebView panes with `App.windowPlan` and `App.viewPlan`:

```pudu
import Std.Desktop.App as App

let mainView = App.viewPlan("main", "index.html")
let window = App.WindowPlan {
  ..App.windowPlan("main", "Workspace", 1120, 720),
  resizable: true,
  views: [mainView]
}
```

Multiple `ViewPlan` entries can live inside one window by assigning explicit `Webview.Frame` coordinates, enabling split toolbars or side-by-side WebViews.

## Development workflow

Run with `PUDU_DESKTOP_DEV=1` to enable live frontend rescanning and DevTools access:

```bash
PUDU_DESKTOP_DEV=1 pudu run Main.pudu
```

Set `rememberWindows: true` on `App.App` to persist and restore window geometry across launches via `Std.Desktop.Chrome`, and `singleInstance: true` to focus the running instance when launched a second time.
