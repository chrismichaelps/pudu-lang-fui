---
title: Native App Configuration
description: Declarative [app] manifest configuration in pudu.toml for iOS and Android builds.
---

# App Configuration

Mobile applications built with Pudu require no external platform folders. All bundle metadata, permissions, URL schemes, orientations, and usage descriptions live in `pudu.toml` under `[app]`.

## `pudu.toml` `[app]`

```toml
[package]
name = "acme-app"
version = "2.4.0"

[app]
display-name = "Acme Mobile"
identifier = "com.acme.mobile"
build = "88"
scheme = "acmemobile"
orientation = "portrait"
permissions = ["camera", "biometrics", "notifications", "location"]
camera-usage = "Scan QR codes and documents."
biometrics-usage = "Unlock your vault."
```

## iOS Info.plist and Privacy

When building an iOS `.app` bundle, the compiler automatically generates:

- `Info.plist` with `CFBundleIdentifier`, `CFBundleDisplayName`, `CFBundleShortVersionString`, `CFBundleVersion`, `CFBundleURLTypes`, `UISupportedInterfaceOrientations`, and `NS*UsageDescription` keys.
- `PrivacyInfo.xcprivacy` declaring required-reason platform API categories.

## Android Manifest

When building an Android `.apk`, the compiler automatically generates `AndroidManifest.xml` with:

- Custom `package`, `android:label`, `android:versionName`, and `android:versionCode`.
- `<uses-permission>` entries for each permission listed in `permissions`.
- `android:screenOrientation` when `orientation` is `portrait` or `landscape`.
- A browsable `ACTION_VIEW` `<intent-filter>` when `scheme` is set.

## Zero-Folder Packages

Third-party packages distribute Pudu modules alongside any native host sources without requiring generated platform directories. Installing a package and running `pudu build` compiles, links, merges permissions, and signs the application in a single command.
