---
title: File Upload
description: An accessible file dropzone and file list.
---

# File Upload

An accessible file dropzone and file list.

<div class="fui-preview"><a href="../previews/file-upload.html">Open the File Upload preview</a></div>

## Installation

```bash
fui add file-upload
```

## Usage

```pudu
FileUpload.fileUpload(FileUpload.Comfortable).css("inline-size", "24rem").holding([
  FileUpload.dropzone("release-bundle").holding([
    FileUpload.input("release-bundle", ".tar.gz,.zip", true),
    FileUpload.prompt().says("Drop release archives here or browse"),
    FileUpload.hint().says("TAR.GZ or ZIP up to 50 MB")
  ]),
  FileUpload.list().holding([
    FileUpload.fileItem().holding([H.words("pudu-0.1.4-darwin-arm64.tar.gz"), Badge.badge(Badge.Secondary).says("Ready")])
  ])
])
```

## API

```pudu
/// Vertical spaciousness of the dropzone.
export type Density = Compact | Comfortable

/// Root container for a file upload control.
export fn fileUpload(density: Density) -> H.Node

/// Interactive dropzone label bound to its native file input by `id`.
export fn dropzone(id: Str) -> H.Node

/// Visually hidden native file input preserving full keyboard access.
export fn input(id: Str, accept: Str, multiple: Bool) -> H.Node

/// Primary call to action inside the dropzone.
export fn prompt() -> H.Node

/// Secondary constraints text such as accepted types and size limits.
export fn hint() -> H.Node

/// Container listing selected or uploaded files.
export fn list() -> H.Node

/// One file entry inside the list.
export fn fileItem() -> H.Node

/// The styles of a file upload control.
export fn style() -> Css.Block
```
