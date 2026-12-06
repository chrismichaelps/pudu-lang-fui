---
title: Timeline
description: A chronological event feed with status markers.
---

# Timeline

A chronological event feed with status markers.

<div class="fui-preview"><a href="../previews/timeline.html">Open the Timeline preview</a></div>

## Installation

```bash
fui add timeline
```

## Usage

```pudu
Timeline.timeline().css("inline-size", "24rem").holding([
  Timeline.item(Timeline.Complete).holding([Timeline.marker(), Timeline.body().holding([Timeline.heading().says("Compiler 0.1.4 tagged"), Timeline.time().says("09:15"), Timeline.detail().says("Native, mobile, and desktop targets verified.")])]),
  Timeline.item(Timeline.Active).holding([Timeline.marker(), Timeline.body().holding([Timeline.heading().says("Publishing package registry"), Timeline.time().says("09:22"), Timeline.detail().says("Uploading macOS, Linux, and Windows archives.")])]),
  Timeline.item(Timeline.Pending).holding([Timeline.marker(), Timeline.body().holding([Timeline.heading().says("Announce release"), Timeline.time().says("Pending"), Timeline.detail().says("Update documentation and changelog.")])])
])
```

## API

```pudu
/// Lifecycle state of a timeline entry.
export type Status = Pending | Active | Complete | Failed

/// An ordered list of chronological events.
export fn timeline() -> H.Node

/// One chronological entry carrying its status.
export fn item(status: Status) -> H.Node

/// The dot marker anchored on the timeline rail.
export fn marker() -> H.Node

/// The content column beside the marker.
export fn body() -> H.Node

/// The entry's title.
export fn heading() -> H.Node

/// The entry's timestamp or sequence label.
export fn time() -> H.Node

/// Supporting detail for the entry.
export fn detail() -> H.Node

/// The styles of a timeline.
export fn style() -> Css.Block
```
