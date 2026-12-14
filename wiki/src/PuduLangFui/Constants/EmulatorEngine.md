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

Zero-dependency host engine (`PuduPlayerEngine`) for `[[src/PuduLangFui/Native/Emulator]]`. It owns the `App.pudu` live editor, the in-browser Pudu UI lexer and evaluator, the Events console, platform and appearance switching, fit-to-stage scaling of the device, and the message bridge to the sandboxed screen described in `[[src/PuduLangFui/Constants/EmulatorRuntime]]`.

## Interface

### Constants

```pudu
export const ENGINE_SCRIPT: Str
```

## Algorithm

1. `PuduPlayerEngine` keeps a snapshot state object (`files`, `activeFile`, `platform`, `theme`, `diagnostics`, `logs`) and exposes `getState`, `updateFiles`, `sendCodeChanges`, `setPlatform`, `setTheme`, `addStateListener`, and `addLogListener`.
2. The theme starts from the embedding documentation page's current appearance, and the appearance button in the footer flips it for both the chrome and the screen.
3. Edits in the editor call `updateFiles`, which schedules a debounced pass (`codeChangesDelay`). `sendCodeChanges` runs the pass immediately.
4. The lexer and recursive-descent evaluator read `let` bindings, arrays, tuples, records, single-argument lambdas, string interpolation, and the `P.*`, `C.*`, and `N.*` view constructors into a node tree.
5. The editor is highlighted on every keystroke: a `<pre>` overlay with token spans sits under the `<textarea>`, and the gutter keeps line numbers in step.
6. Syntax or evaluation errors write to the error banner and the Events console.
7. The engine posts `{source:'pudu-host', type:'config'}` when the platform or theme changes and `{source:'pudu-host', type:'render'}` with a new tree after each successful pass. It accepts `{source:'pudu-runtime', type:'ready'|'rendered'|'event'}` from the screen. `event` messages (Tapped, Toggled, Valued, Changed) are written to the console and counted on the Events toggle, and the last one shows in the footer.
8. The device's logical layer (`[data-fui-logical]`) is scaled to fit the stage: the fit scale times the platform's logical scale (0.707 on iOS, 0.684 on Android, 1 on Web). Lock-screen dragging converts pointer distance by the same product. The status bar clock is refreshed every 15 seconds from the viewer's local time.
9. The lock state is a single value. Each change logs `Device(locked)` or `Device(unlocked)` to the Events console and sets `data-locked` on the player root, which starts as `"true"`.

## Negative Logic (Prohibited Paths)

- ❌ Never use `eval`, `new Function`, or `innerHTML` for user-edited code or node text.
- ❌ Never accept runtime messages from a source other than `pudu-runtime`, and never send tree data to a screen that is not the player's own frame.
- ❌ Never require an external bundler, cloud container, or network connection to live-edit and preview Pudu mobile trees.

## Grill Log

- **Q:** Why build a dedicated in-browser Pudu UI expression parser and evaluator instead of sending edits to a remote compiler service?
  **A:** Evaluating declarative `P.*` / `C.*` / `N.*` view trees in the browser keeps live updates within a single render pass, works offline on static hosting, and avoids server cost and cold-start queues. _Rejected:_ cloud bundling servers or remote virtual device streaming.

- **Q:** Why keep `ENGINE_SCRIPT` in `Constants/EmulatorEngine.pudu` separate from `Constants/EmulatorAssets.pudu`?
  **A:** The stylesheet and the engine are different layers of text. Keeping them in separate `Constants/` modules keeps each file well under the 500-line module limit. _Rejected:_ combining CSS and the engine into one oversized file.

- **Q:** Why was URL-hash sharing, Copy, and Reset removed from the engine?
  **A:** The player is a documentation device for reading and trying a tree, not a sharing tool. Removing the `#pudu=` encoding and the `reset` and `getShareUrl` methods keeps the engine to editing, evaluating, and the screen bridge. _Rejected:_ keeping sharing controls that the redesigned header no longer exposes.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Native/Emulator]] · [[src/PuduLangFui/Constants/EmulatorRuntime]]
