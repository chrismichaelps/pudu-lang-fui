# Surfaces, Toast & Canvas

Styled containers (`P.box`), floating notification banners (`P.toast`), composited opacity wrappers (`P.opacity`), and 2D vector drawing surfaces (`P.canvas`) project directly onto native iOS and Android layers and evaluate live in the browser player.

<iframe class="fui-preview" src="../previews/native-surfaces.html" title="Native Surfaces, Toast and Canvas preview" loading="lazy" style="inline-size:100%;block-size:660px;border:0;border-radius:14px"></iframe>

## API

```pudu
import PuduLangFui.Native.Primitives as P

P.box("#0ea5e91a", 14u32, 12u32, P.text("Custom radius and padding"))
P.toast("Keychain secret synced", P.Primary)
P.opacity(65u32, P.card([P.muted("Dimmed card")]))
P.canvas(280u32, 84u32, "2D Vector Surface")
```
