---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorScreen.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, native, emulator, styles]
aliases: [PuduLangFui.Constants.EmulatorScreen]
---

# PuduLangFui.Constants.EmulatorScreen

## Purpose

Stylesheet for the native controls inside the sandboxed device screen of `[[src/PuduLangFui/Native/Emulator]]`. It gives iOS, Android, and Web their own control styling, keyed by the platform and appearance set on the screen root.

## Interface

### Constants

```pudu
export const SCREEN_STYLES: Str
```

## Algorithm

Defines tokens on `:root` in the create page's default neutral palette: background, foreground, card, primary (`oklch(0.205 0 0)`), destructive (`oklch(0.577 0.245 27.325)`), secondary, muted, border, input, and ring, with a 10px base radius. Dark values are defined under `[data-theme="dark"]`. The base rules set the 44px control height and the system font stack. Rules selected by `[data-platform="android"]` and `[data-platform="web"]` on the screen root override text styles, surfaces, and controls for those platforms, and the unqualified rules serve iOS. Each platform reads the shared tokens, so the same tree gets a platform-specific look without changing the node code. Danger buttons and danger toasts use a soft destructive tint: destructive text on a 10 to 12 percent destructive wash, which keeps screens inside the black-and-white palette. Flowing text previews use the line clamp and `text-wrap` rules, and covered scroll areas use scroll padding on the top edge. Thin surfaces such as rows render as subtle cards, and only caption badges render as pills. Fields inside a row flex to fill the row, and buttons keep their width. Sizes are written in the platform's logical units (points on iOS, dp on Android) because the screen is laid out at logical size and scaled into the bezel by the chassis. An Android slider therefore uses a 4×44 dp handle on a 16 dp track, matching the Material specification at real scale.

## Negative Logic (Prohibited Paths)

- ❌ Never load external fonts or stylesheets; the system font stack is the only typeface.
- ❌ Never style the device chassis here. Chassis styles belong to `[[src/PuduLangFui/Constants/EmulatorAssets]]`.

## Grill Log

- **Q:** Why does the screen use the create page's default neutral palette instead of a platform-specific palette?
  **A:** A device preview should read as part of the same documentation system as the page that hosts it. Using the default create palette keeps the screen consistent with the examples the user is already looking at, and it keeps one set of tokens to maintain. _Rejected:_ per-platform brand colors, which would make the preview look like a branded app rather than a neutral reference.

- **Q:** Why key the rules on `data-platform` and `data-theme` rather than separate stylesheets?
  **A:** One sheet with attribute selectors lets the screen switch platform or appearance by changing two attributes, with no reload and no second document. _Rejected:_ three stylesheets loaded per platform, which would need a re-render on every switch.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Native/Emulator]] · [[src/PuduLangFui/Constants/EmulatorAssets]] · [[src/PuduLangFui/Constants/EmulatorScreenWidgets]]
