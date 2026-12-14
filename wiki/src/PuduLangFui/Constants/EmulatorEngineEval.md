---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorEngineEval.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants]
aliases: [PuduLangFui.Constants.EmulatorEngineEval]
---

# PuduLangFui.Constants.EmulatorEngineEval

## Purpose

Flat `Std.Web.Script` statements implementing the in-browser Pudu syntax highlighter, lexer, parser, constructor tables, and evaluator used by `EmulatorEngine`.

## Interface

### Signatures

```pudu
export fn statements() -> Array[Js.Stmt]
```

## Algorithm

Builds the highlighter (`paintLine`), lexer (`lex`), string interpolation (`interp`), factory constructor tables (`callFn`), and recursive-descent evaluator (`evalSource`) as typed `Std.Web.Script` AST statements. The constructor tables also build the flowing and covered previews (line clamp, `text-wrap`, scroll padding).

## Grill Log

- **Q:** Why separate `EmulatorEngineEval` from `EmulatorEngine`?
  **A:** Keeps both modules focused, readable, and well under the 500-line file cap enforced by `LayoutTest`. _Rejected:_ one monolithic 700-line file.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]]
