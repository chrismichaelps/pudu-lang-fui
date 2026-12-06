---
title: Stat
description: A metric card displaying a figure, label, and trend.
---

# Stat

A metric card displaying a figure, label, and trend.

<div class="fui-preview"><a href="../previews/stat.html">Open the Stat preview</a></div>

## Installation

```bash
fui add stat
```

## Usage

```pudu
H.div().css("display", "grid").css("grid-template-columns", "repeat(2, minmax(0, 1fr))").css("gap", "var(--fui-space-3)").css("inline-size", "26rem").holding([
  Stat.stat().holding([Stat.label().says("Active workspaces"), Stat.value().says("14,820"), Stat.delta(Stat.Up).says("+12.4%"), Stat.note().says("Compared to last month")]),
  Stat.stat().holding([Stat.label().says("Median build"), Stat.value().says("184 ms"), Stat.delta(Stat.Down).says("-9.1%"), Stat.note().says("Native C11 pipeline")])
])
```

## API

```pudu
/// Direction of a metric change.
export type Trend = Neutral | Up | Down

/// A metric container.
export fn stat() -> H.Node

/// The metric's name or category.
export fn label() -> H.Node

/// The primary headline figure.
export fn value() -> H.Node

/// A change indicator carrying its semantic trend direction.
export fn delta(trend: Trend) -> H.Node

/// Optional supporting context below the value.
export fn note() -> H.Node

/// The styles of a stat card.
export fn style() -> Css.Block
```
