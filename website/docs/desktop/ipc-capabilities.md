---
title: IPC & Capabilities
description: Register typed commands, streaming progress handlers, raw binary endpoints, and explicit capability grants.
---

# IPC & Capabilities

Desktop frontends communicate with native Pudu code through `Std.Desktop.Ipc`. Every request is authenticated with a per-view invoke key and checked against `Std.Desktop.Capability.Grants`.

## Command kinds

| Constructor | Signature | Use case |
| --- | --- | --- |
| `Ipc.command(name, handler)` | `fn(Req, &Ipc.Call) -> Result[Res, Ipc.Failure]` | Typed JSON request and response. |
| `Ipc.streamCommand(name, handler)` | `fn(Req, &Ipc.Stream[T], &Ipc.Call) -> Result[Res, Ipc.Failure]` | Incremental progress updates via `Ipc.post` and `Ipc.finish`. |
| `Ipc.rawCommand(name, handler)` | `fn(Bytes, &Ipc.Call) -> Result[Bytes, Ipc.Failure]` | Unencoded binary payloads. |

## Streaming example

```pudu
import Std.Desktop.Ipc as Ipc
import Std.Desktop.Shape as Shape
import Std.Json as Json

type Counting = { text: Str } derives Json.Decode, Shape.Describe

fn count(request: Counting, progress: &Ipc.Stream[Int], call: &Ipc.Call) -> Result[Int, Ipc.Failure] {
  var seen = 0

  for word in request.text.split(" ") {
    if word.isEmpty() { continue }
    seen = seen + 1
    let _ = Ipc.post(progress, &seen)
  }

  let _ = Ipc.finish(progress)

  Ok(seen)
}
```

## Explicit capability grants

Commands are denied by default until explicitly granted to a view label:

```pudu
import Std.Desktop.Capability as Capability

let mainGrant = Capability.Capability {
  ..Capability.capability("main"),
  views: ["main"],
  allow: [Capability.permit("save"), Capability.permit("count")],
  deny: ["admin:*"]
}
```
