---
title: Media, Metrics & Sheets
description: Native WebView, Video player, KPI metric cards, tab bars, and action sheets.
---

# Media, Metrics & Sheets

Embed web content and video alongside mobile dashboard metrics, tab bars, and action sheets using `PuduLangFui.Native.Primitives` and `PuduLangFui.Native.Composites`.

<div class="fui-preview"><a href="../previews/native-media.html">Open Media, Metrics &amp; Sheets player</a></div>

## Constructors

| Function | Role |
| --- | --- |
| `P.webView(url, tag)` | Embedded native WebView bound to `Std.Mobile.Control.Web`. |
| `P.video(source, playing, looping, tag)` | Native video surface bound to `Std.Mobile.Control.Video`. |
| `C.metricCard(label, value, delta, tone)` | Compact KPI card with semantic delta badge. |
| `C.tabBar(tabs, selected, tag)` | Destination switcher rendered on a thick platform surface. |
| `C.actionSheet(title, message, actions)` | Modal action sheet listing semantic action buttons. |
| `C.mediaCard(title, subtitle, source, tag)` | Card pairing a native image preview with title and subtitle. |
