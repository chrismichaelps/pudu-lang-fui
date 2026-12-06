---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorAssets.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, native, emulator]
aliases: [PuduLangFui.Constants.EmulatorAssets]
---

# PuduLangFui.Constants.EmulatorAssets

## Purpose

Stylesheet for the player shell of `[[src/PuduLangFui/Native/Emulator]]`. It covers the header, the code pane with its editor and console, the footer and its sliding platform switcher, and the device chassis for iOS, Android, and Web, including the boot and lock layers, in light and dark appearance. The chassis colors use the documentation site's neutral tokens. The screen's own control styles are in `[[src/PuduLangFui/Constants/EmulatorScreen]]`.

## Interface

### Constants

```pudu
export const PLAYER_STYLES: Str
```

## Algorithm

Defines custom properties on the player root for surfaces, borders, text, the danger color, and the syntax palette. Layout uses logical properties. The stylesheet defines the header and meta row, the split body, the editor overlay with gutter, the error banner, the collapsible Events drawer, the footer, the switcher thumb positioned by `--i`, the appearance button, and the device chassis with its hardware keys, island, punch-hole, status bar, and web bar. On iOS the status bar centers its time and icons in the two areas beside the island. The device's `[data-fui-logical]` layer is sized at the platform's logical dimensions and scaled into the bezel, so the status bar, home indicator, island or camera, boot, and lock layers keep real-device proportions. The boot and lock layers use the chassis tokens and drop their motion under `prefers-reduced-motion`. A `data-theme="dark"` block on the player root redefines the same tokens.

## Negative Logic (Prohibited Paths)

- ❌ Never import runtime or effectful modules; this file belongs to the pure `Constants` layer.
- ❌ Never load external stylesheets or fonts at runtime.
- ❌ Never style the screen's controls here; those belong to `EmulatorScreen`, which is loaded inside the sandboxed frame.

## Grill Log

- **Q:** Why separate the player stylesheet into `Constants/EmulatorAssets.pudu` and the engine into `Constants/EmulatorEngine.pudu`?
  **A:** Separating the CSS from the engine script honors the repository's layer discipline and keeps every file well under the 500-line module limit. _Rejected:_ combining large CSS and JS literals in `Native/Emulator.pudu`.

- **Q:** Why does the chassis use the documentation site's neutral tokens rather than a device-specific palette?
  **A:** The player is part of the documentation page, so its chrome should match the page's neutral surfaces and borders. The device's own control colors come from the screen stylesheet instead. _Rejected:_ a separate brand palette for the chassis, which would clash with the page around it.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Native/Emulator]] · [[src/PuduLangFui/Constants/EmulatorScreen]] · [[src/PuduLangFui/Constants/EmulatorChassisStyles]]
