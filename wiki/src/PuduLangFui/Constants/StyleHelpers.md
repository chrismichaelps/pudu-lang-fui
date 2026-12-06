---
type: module
path: "@root/src/PuduLangFui/Constants/StyleHelpers.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, styles]
aliases: [PuduLangFui.Constants.StyleHelpers]
---

# PuduLangFui.Constants.StyleHelpers

## Purpose

Flat, reusable stylesheet builders over `Std.Web.Style` shared by style modules in `Constants`.

## Interface

### Signatures

```pudu
export fn selList(items: Array[S.Selector]) -> S.Selector
export fn compound(parts: Array[S.Selector]) -> S.Selector
export fn customProp(name: Str, value: Str) -> S.Decl
export fn customProps(entries: Array[(Str, Str)]) -> Array[S.Decl]
export fn colorTokens(entries: Array[(Str, S.Color)]) -> Array[S.Decl]
export fn pxF(value: Float64) -> S.Length
export fn oklchA(lightness: Float64, chroma: Float64, hue: Float64, alpha: Str) -> S.Color
export fn rules(entries: Array[(S.Selector, Array[S.Decl])]) -> Array[S.Statement]
```

## Algorithm

Wraps common `Std.Web.Style` patterns (selector lists, compound selectors, custom property batches, fractional pixel lengths, alpha `oklch` colors, and flat rule tables) so every stylesheet module stays flat, typed, and readable.

## Grill Log

- **Q:** Why place `StyleHelpers` in `Constants` instead of `Utils`?
  **A:** `Constants` is layer 0 and can only import `Constants` and pure `Std.*`. Putting `StyleHelpers` in `Constants` lets `Css`, `LookBase`, `EmulatorAssets`, and `EmulatorScreen` share it without breaking layer rules. _Rejected:_ duplicating selector and token builders across every stylesheet module.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[CHANGELOG]]
