---
title: Packaging & Updates
description: Package native macOS, Windows, and Linux bundles and produce update archives.
---

# Packaging & Updates

`Std.Desktop.Bundle` packages a compiled Pudu desktop binary and its Foundation UI frontend assets into native distributables for every desktop operating system.

## Platform targets

| OS | Bundle format | Module |
| --- | --- | --- |
| macOS | `.app` bundle &amp; `.dmg` | `Std.Desktop.Bundle.Mac` |
| Windows | `.exe` &amp; installer | `Std.Desktop.Bundle.Windows` |
| Linux | `.deb` &amp; `.rpm` packages | `Std.Desktop.Bundle.Linux`, `Std.Desktop.Bundle.Rpm` |

## Building a native bundle

Compile your application natively with Pudu 0.1.4 and invoke `Std.Desktop.Bundle.bundle` with your `Bundle.Config`:

```bash
pudu build --native Main.pudu -o dist/notes
```

For automated updates, produce signed archives with `Bundle.updateArchive(&config, &inputs, platform, buildTime)` and consume them through `Std.Desktop.Update`.
