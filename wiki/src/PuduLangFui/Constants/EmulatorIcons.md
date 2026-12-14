---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorIcons.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, native, emulator, icons]
aliases: [PuduLangFui.Constants.EmulatorIcons]
---

# PuduLangFui.Constants.EmulatorIcons

## Purpose

Inline SVG glyphs for the chrome of `[[src/PuduLangFui/Native/Emulator]]`: the device status bar, the Web address bar, the lock screen slide thumb, the appearance button, and the platform switcher. It also exports the Pudu logo used by the boot layer.

## Interface

### Constants

```pudu
export const SIGNAL: Str
export const WIFI: Str
export const BATTERY: Str
export const ARROW: Str
export const SUN: Str
export const MOON: Str
export const PHONE_PILL: Str
export const PHONE_DOT: Str
export const WINDOW: Str
export const LOCK: Str
export const LOGO: Str
```

## Algorithm

Each constant is a self-contained `<svg>` string with `aria-hidden="true"`, drawn in `currentColor` so the glyph takes its color from the surrounding text. `SIGNAL`, `WIFI`, and `BATTERY` form the status bar. `LOCK` precedes the Web address. `ARROW` is the chevron on the lock screen slide thumb. `SUN` and `MOON` are both emitted in the appearance button, and the button's styles select which one is visible. `PHONE_PILL`, `PHONE_DOT`, and `WINDOW` label the iOS, Android, and Web options of the switcher. `LOGO` is the Pudu logo drawn as two paths, the bar and the stem, so the boot layer can animate each part separately.

## Negative Logic (Prohibited Paths)

- ❌ Never load icons from an external font, sprite, or image URL.
- ❌ Never use brand or product marks as glyphs; every icon is a generic shape.

## Grill Log

- **Q:** Why inline SVG constants rather than an icon font or image files?
  **A:** Inline SVG needs no network request, follows the text color in both appearances, and stays in the pure `Constants` layer as plain text. _Rejected:_ an icon font, which adds a network dependency and a second font to load.

- **Q:** Why are the glyphs generic shapes rather than device artwork?
  **A:** The status bar and switcher only need to identify a platform, and generic shapes keep the player neutral and free of third-party marks. _Rejected:_ detailed device illustrations, which would add weight and imply a specific product.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Native/Emulator]]
