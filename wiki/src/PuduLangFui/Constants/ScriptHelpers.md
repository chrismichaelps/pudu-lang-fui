---
type: module
path: "@root/src/PuduLangFui/Constants/ScriptHelpers.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants]
aliases: [PuduLangFui.Constants.ScriptHelpers]
---

# PuduLangFui.Constants.ScriptHelpers

## Purpose

Flat, reusable AST builders over `Std.Web.Script` shared by script modules in `Constants` and components.

## Interface

### Signatures

```pudu
export fn ret(value: Js.Expr) -> Js.Stmt
export fn retNone() -> Js.Stmt
export fn onDoc(eventType: Str, body: Array[Js.Stmt]) -> Js.Stmt
export fn onDocCapture(eventType: Str, body: Array[Js.Stmt]) -> Js.Stmt
export fn renderIife(body: Array[Js.Stmt]) -> Str
export fn renderGuarded(flag: Str, body: Array[Js.Stmt]) -> Str
export fn renderProgram(body: Array[Js.Stmt]) -> Str
export fn add(left: Js.Expr, right: Js.Expr) -> Js.Expr
export fn sub(left: Js.Expr, right: Js.Expr) -> Js.Expr
export fn mul(left: Js.Expr, right: Js.Expr) -> Js.Expr
export fn div(left: Js.Expr, right: Js.Expr) -> Js.Expr
export fn ge(left: Js.Expr, right: Js.Expr) -> Js.Expr
export fn le(left: Js.Expr, right: Js.Expr) -> Js.Expr
```

## Algorithm

Wraps common `Std.Web.Script` patterns (guarded IIFEs, document listeners, returns, binary math) so every script module stays flat and easy to read.

## Grill Log

- **Q:** Why place `ScriptHelpers` in `Constants` instead of `Utils`?
  **A:** `Constants` is layer 0 and can only import `Constants` and pure `Std.*`. Putting `ScriptHelpers` in `Constants` lets all `*Script.pudu` modules in `Constants` and components import it without breaking layer rules. _Rejected:_ duplicating helper wrappers in every script file.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]]
