---
title: Rating
description: An accessible score indicator of filled and empty marks.
---

# Rating

An accessible score indicator of filled and empty marks.

<div class="fui-preview"><a href="../previews/rating.html">Open the Rating preview</a></div>

## Installation

```bash
fui add rating
```

## Usage

```pudu
Rating.rating(Rating.Large, "4 out of 5").holding([
  Rating.item(true),
  Rating.item(true),
  Rating.item(true),
  Rating.item(true),
  Rating.item(false),
  Rating.score().says("4.0 / 5")
])
```

## API

```pudu
/// Visual scale of rating marks.
export type Size = Small | Medium | Large

/// A rating row carrying its screen-reader score summary.
export fn rating(size: Size, label: Str) -> H.Node

/// One visual rating mark; `filled` indicates whether the mark counts toward the score.
export fn item(filled: Bool) -> H.Node

/// An optional visible numeric score beside the marks.
export fn score() -> H.Node

/// The styles of a rating indicator.
export fn style() -> Css.Block
```
