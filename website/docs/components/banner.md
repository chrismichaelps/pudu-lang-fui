---
title: Banner
description: A full-width announcement or status bar.
---

# Banner

A full-width announcement or status bar.

<div class="fui-preview"><a href="../previews/banner.html">Open the Banner preview</a></div>

## Installation

```bash
fui add banner
```

## Usage

```pudu
Banner.banner(Banner.Accent).css("inline-size", "28rem").holding([
  Banner.content().holding([
    Banner.title().says("Pudu 0.1.4 is available"),
    Banner.description().says("Compile native executables, mobile apps, and desktop bundles.")
  ]),
  Banner.actions().holding([Button.button(Button.props().size(Button.Small)).says("Release notes")])
])
```

## API

```pudu
/// Semantic urgency of a banner.
export type Tone = Neutral | Accent | Warning | Destructive

/// A full-width announcement bar.
export fn banner(tone: Tone) -> H.Node

/// The leading text region of a banner.
export fn content() -> H.Node

/// The banner's concise headline.
export fn title() -> H.Node

/// Supporting copy inside a banner.
export fn description() -> H.Node

/// Trailing controls or links inside a banner.
export fn actions() -> H.Node

/// The styles of a banner.
export fn style() -> Css.Block
```
