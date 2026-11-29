---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorEngine.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, native, emulator, engine]
aliases: [PuduLangFui.Constants.EmulatorEngine]
---

# PuduLangFui.Constants.EmulatorEngine

## Purpose

Zero-dependency in-browser live player engine (`PuduPlayerEngine`) for `[[src/PuduLangFui/Native/Emulator]]`, providing virtual file state management, debounced live Pudu UI parsing and evaluation, instant DOM projection into iOS, Android, and Web frames, observable state and log listeners, diagnostic reporting, and URL-hash state sharing.

## Interface

### Constants

```pudu
export const ENGINE_SCRIPT: Str
```

## Algorithm

1. `PuduPlayerEngine` maintains an immutable-snapshot state object (`files`, `activeFile`, `platform`, `theme`, `diagnostics`, `logs`) with `getState`, `updateFiles`, `sendCodeChanges`, `setPlatform`, `setTheme`, `reset`, `getShareUrl`, `addStateListener`, and `addLogListener`.
2. When `App.pudu` is edited in the live code editor, `updateFiles` schedules a debounced (`codeChangesDelay = 180` ms) compilation pass (or immediate execution via `sendCodeChanges`).
3. The embedded lexer and recursive-descent evaluator parses Pudu `let` bindings, arrays, tuples, records, single-argument lambdas, string interpolation, and `P.*`, `C.*`, and `N.*` view constructors into a typed node tree in under one millisecond.
4. The DOM projector mounts the resulting node tree safely via `document.createElement` and `textContent` directly into `[data-fui-viewport]`, preserving zero network dependencies and preventing markup injection.
5. Syntax or evaluation errors emit structured diagnostics to `[data-fui-error-banner]` and the Event Console without crashing the player.
6. A live syntax highlighter keeps the editor overlay and line-number gutter synchronized on every keystroke, and `#pudu=` URL hash encoding enables serverless state sharing.

## Negative Logic (Prohibited Paths)

- ❌ Never use `eval`, `new Function`, or `innerHTML` for user-edited code or node text.
- ❌ Never require an external bundler, cloud container, or network connection to live-edit and preview Pudu mobile trees.

## Grill Log

- **Q:** Why build a dedicated in-browser Pudu UI expression parser/evaluator instead of sending edits to a remote compiler service?
  **A:** Evaluating declarative `P.*` / `C.*` / `N.*` view trees directly in the browser achieves sub-millisecond live updates, works offline on static hosting, eliminates server costs and cold-start queues, and supports full `updateFiles` / `addStateListener` / `addLogListener` engine ergonomics in a few kilobytes. _Rejected:_ cloud bundling servers or remote virtual device streaming.

- **Q:** Why keep `ENGINE_SCRIPT` in `Constants/EmulatorEngine.pudu` separate from `Constants/EmulatorAssets.pudu`?
  **A:** Keeping the stylesheet in `EmulatorAssets.pudu` and the live player engine in `EmulatorEngine.pudu` keeps every source file compact, readable, and well under the 500-line module limit. _Rejected:_ combining CSS and the full parser/evaluator engine into one oversized file.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Native/Emulator]]
