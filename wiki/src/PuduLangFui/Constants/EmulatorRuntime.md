---
type: module
path: "@root/src/PuduLangFui/Constants/EmulatorRuntime.pudu"
fidelity: Active
grammar: "[[grammar/pudu]]"
tags: [module, constants, native, emulator, runtime]
aliases: [PuduLangFui.Constants.EmulatorRuntime]
---

# PuduLangFui.Constants.EmulatorRuntime

## Purpose

Script that runs inside the sandboxed device screen of `[[src/PuduLangFui/Native/Emulator]]`. It mounts the rendered tree, owns the state of interactive controls, and reports interactions to the player. It is the screen side of the message contract shared with `[[src/PuduLangFui/Constants/EmulatorEngine]]`.

## Interface

### Constants

```pudu
export const RUNTIME_SCRIPT: Str
```

## Algorithm

1. On load the runtime posts `{source:'pudu-runtime', type:'ready'}` to the parent.
2. On a `pudu-host` `render` message, it replaces the contents of the `main#app` element with a tree built by `createElement`, `setAttribute`, and `textContent`. Text from the tree never passes through `innerHTML`.
3. It handles the node kinds the projector emits (labels, buttons, columns, rows, fields, text areas, search fields, toggles, sliders, steppers, segments, scroll regions, recycled windows, styled, painted, surfaced, progress, activity, symbols, images, named, animated, refreshing, boxes, toasts, opacity, and canvases). Flowing nodes apply a line clamp and balanced `text-wrap`, and covered nodes apply scroll padding.
4. Control state (toggle on or off, slider and stepper values, selected segment, field text) lives in the screen. Each change updates the element in place and posts the matching event.
5. Interactions post `{source:'pudu-runtime', type:'event', payload}` with one of four kinds: `Tapped` (button or segment), `Toggled` (toggle), `Valued` (slider or stepper), or `Changed` (field or text area). The player writes each event to the Events console.
6. After a render, the runtime posts `rendered` so the player can update the status pill.

## Negative Logic (Prohibited Paths)

- ❌ Never write tree text with `innerHTML`. Labels and values are inserted as text nodes.
- ❌ Never post to any target other than the parent frame, and never read data from the parent except `pudu-host` messages.
- ❌ Never reach the host documentation page's DOM or storage from inside the screen.

## Grill Log

- **Q:** Why mount with `createElement` and `textContent` rather than an HTML string?
  **A:** Text from user-edited source reaches the screen as text nodes, so no markup in a label or field value can execute. This is the same escaping rule the host projector follows. _Rejected:_ `innerHTML` mounting, which would make escaping depend on every string.

- **Q:** Why keep control state in the screen rather than round-tripping each change to the host?
  **A:** A toggle or slider should respond at once, and the player only needs the event. Keeping state local to the screen makes a control behave like a real one while the editor is idle. _Rejected:_ host-driven state for every interaction, which adds a message round-trip per tap.

## Referenced by

[[src/PuduLangFui/Constants/_MOC]] · [[src/PuduLangFui/Native/Emulator]] · [[src/PuduLangFui/Constants/EmulatorEngine]]
