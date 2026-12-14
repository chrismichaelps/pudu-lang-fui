---
type: module
path: "@root/src/PuduLangFui/Constants/WidgetScriptsCore.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants]
aliases: [PuduLangFui.Constants.WidgetScriptsCore]
---

# PuduLangFui.Constants.WidgetScriptsCore

## Purpose

Flat `Std.Web.Script` builders for the first group of interactive widget scripts (`slider`, `carousel`, `combobox`, `otp`, `resizable`, `calendar`).

## Interface

### Signatures

```pudu
export fn slider() -> Str
export fn carousel() -> Str
export fn combobox() -> Str
export fn otp() -> Str
export fn resizable() -> Str
export fn calendar() -> Str
```

## Algorithm

Each function builds a window-flag-guarded IIFE using `Std.Web.Script` and `ScriptHelpers.renderGuarded`.

## Grill Log

- **Q:** Why split `WidgetScriptsCore` from `WidgetScripts`?
  **A:** Keeping each file well under the 500-line layout rule while preserving all exported `const` names in `WidgetScripts`. _Rejected:_ cramming all 13 AST builders into one oversized file.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]]
