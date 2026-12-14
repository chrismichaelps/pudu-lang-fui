---
type: changelog
tags: [changelog]
---

# Changelog

## 2026-12-14 — Device projection and text flow primitives (#27)

- Added `[[src/PuduLangFui/Native/Device]]`, which projects a `Native.Node` tree onto `Std.Mobile.View`
  and lists the gaps the platform view cannot hold through `gaps` and `explain`.
- Added `Cut`, `Wrapping`, `Flow`, and the `Flowing` and `Covered` constructors to
  `[[src/PuduLangFui/Native/Node]]`, with `clipped`, `flowing`, `balanced`, and `covered` in
  `[[src/PuduLangFui/Native/Primitives]]`.
- Added flowing and covered previews to `[[src/PuduLangFui/Native/Emulator]]`, `EmulatorEngineEval`,
  `EmulatorRuntime`, and `EmulatorScreen`.
- Added the website page "On a Device" for the projection.
- Changed `[[src/PuduLangFui/Native/Device]]` so a date picker reads its text on the device's zone clock
  rather than UTC, including across clock changes, and so progress percent reaches the platform in
  thousandths.
- Added `dated` to `[[src/PuduLangFui/Native/Device]]`, which formats the seconds of a `View.Dated` event
  into the text a picker of the same mode takes.
- Added `[unstable]` with `features = ["mobile"]` to `pudu.toml`, because `[[src/PuduLangFui/Native/Device]]`
  uses the `Std.Mobile` modules, which the linter refuses until a package accepts that they may change.

## 2026-12-06 — Release 0.1.2: Std.Web.Style migration, Desktop docs, Web & Native expansion

- Prepared release `0.1.2` (`pudu.toml`, `README.md`).
- Added `[[src/PuduLangFui/Constants/StyleHelpers]]`, `[[src/PuduLangFui/Constants/EmulatorChassisStyles]]`,
  and `[[src/PuduLangFui/Constants/EmulatorScreenWidgets]]`.
- Migrated `PLAYER_STYLES` (`EmulatorAssets`), `SCREEN_STYLES` (`EmulatorScreen`), `LAYER_ORDER` and
  `BASE_LAYER` (`Css`), `INITIAL` and `FRAMES` (`LookBase`), and the preview font `<style>` block in
  `website/Previews.pudu` from raw CSS strings to Pudu 0.1.4's typed `Std.Web.Style` API.

## 2026-12-06 — Desktop overview, expanded Web & Native components, and Pudu Script API

- Updated the Native 0.1.4 banner in `website/Finish.pudu` to reflect that Pudu 0.1.4 is released.
- Expanded `PuduLangFui.Native` with Pudu 0.1.4 controls (`Wheel`, `DatePicker`, `PageIndicator`,
  `ColorWell`, `WebView`, `Video`) and new composites (`settingRow`, `metricCard`, `actionSheet`,
  `tabBar`, `mediaCard`) with live player projection and docs pages.
- Added five Web components (`Banner`, `Stat`, `Rating`, `Timeline`, `FileUpload`) using factory
  tables, logical CSS properties, mirrored wiki pages, catalog registration, previews, and tests.
- Added the `Desktop` section to site navigation with a desktop-style overview page and guides
  documenting `Std.Desktop.*` APIs.
- Refactored all eight website JavaScript assets under `website/template/public/` to be generated
  by flat Pudu modules under `website/Scripts/` using `Std.Web.Script`.

## 2026-12-05 — Release 0.1.1 (#19)

- Released 0.1.1 as tag `v0.1.1` with a GitHub release and the API reference attached; the registry
  serves `@chrismichaelps/pudu-lang-fui@0.1.1`. The package needs Pudu 0.1.4 or later
  ([[handoffs/2026-12-05-pudu-0-1-4]]).

## 2026-12-05 — Pudu 0.1.4 attribute declaration (#19)

- Declared `token(Str)` in [[src/PuduLangFui/Theme/Base/Tokens]], so the `Tokens` derive compiles
  under 0.1.4's rule that every attribute a derive reads is declared.
- Raised the language floor to `>=0.1.4 <0.2.0` and pinned CI to 0.1.4.
- Prepared 0.1.1; check, fmt, lint, 15 suites (341 assertions), the layer check (187 modules),
  `pudu doc`, and `pudu api` are clean under 0.1.4.

## 2026-11-30 — Native landing and device banner (#17)

- The Native overview opens with a hero (an eyebrow carrying the 0.1.4 tag, a headline, two actions, and a lineup of Web, iOS, Android, and Tablet wireframes) followed by a feature row.
- A "Write it once" section runs one tree on live iOS and Android devices through `Emulator.showcase`. `website/NativePreviews.pudu` writes `previews/native-showcase.html` with `Emulator.showcaseDocument`.
- The 0.1.4 notice on other Native pages is now a banner with two tilted phone outlines. The landing page skips it (`website/Finish.pudu` and `website/template/public/main.css`).

## 2026-11-30 — Device player at true device scale (#13)

- The device screen is laid out at the device's logical size and scaled into the bezel, as a screenshot of a real device is: iOS 393×845 points at 0.707, Android 412×891 dp at 0.684, and Web unscaled. A `[data-fui-logical]` layer holds the screen frame, lock screen, status bar, home indicator, and boot layer, so controls, fonts, the island or camera, and status icons keep real-device proportions. Safe-area insets are 54/34 (iOS) and 38/24 (Android) logical units, and lock-screen dragging converts pointer distance by the fit scale times the logical scale.
- The footer no longer shows a live status pill with render time. It shows the Events toggle with its count and the last event, then the appearance button and the platform switcher. Diagnostics stay in the editor's error banner.
- The split-player test asserts that the status pill is absent.
## 2026-11-30 — Native section marked as arriving in Pudu 0.1.4 (#15)

- The navigation shows a 0.1.4 tag beside Native, hidden in the top bar on narrow screens.
- Every Native page carries a notice under its title that the kit needs the unreleased Pudu 0.1.4 compiler, while previews run in the browser player. Styles live in `website/template/public/main.css` (`.fui-release-tag`, `.fui-release-note`).

## 2026-11-30 — Device player redesign with sandboxed screen runtime (#11)

- Reworked `PuduLangFui.Native.Emulator` into a split pane: an editable `App.pudu` pane with gutter, build-time highlighting, an error banner, and an Events console, beside a stage with iOS, Android, and Web device chassis. Share, Copy, and Reset were removed.
- The device screen is a sandboxed `<iframe sandbox="allow-scripts">` built by `screenDocument`, with its own control styles in the new `PuduLangFui.Constants.EmulatorScreen` and interaction runtime in `PuduLangFui.Constants.EmulatorRuntime`.
- `PuduLangFui.Constants.EmulatorEngine` posts `pudu-host` config and render messages and receives `pudu-runtime` ready, rendered, and event messages. URL-hash sharing was removed.
- Added `PuduLangFui.Constants.EmulatorIcons` for the inline SVG glyphs, and restyled `PuduLangFui.Constants.EmulatorAssets` for the new player shell and chassis.
- Device power-on: a boot layer that assembles the Pudu logo — the stem rises, then the rounded bar sweeps in — before fading to the lock screen (about two seconds; skipped under reduced motion). The lock screen has a monochrome wallpaper, live date and time, and a "slide to open" track. Unlocking launches into the app, the power key locks again, and the engine logs `Device(locked|unlocked)`.
- The status bar shows the viewer's local time, refreshed every 15 seconds. On iOS the time and icons center beside the island.
- Danger buttons and toasts use a soft destructive tint, thin surfaces render as subtle cards, and only caption badges render as pills.
- `test/PuduLangFui/Native/NativeTest.pudu` now runs 22 checks covering the sandboxed screen, the lock screen and live clock, the platform radiogroup, and the absence of share, copy, and reset controls.
- On documentation pages the player gets a fixed 720px slot (780px and up to 70rem wide on screens 75rem and wider) and is excluded from the site's auto-height and centered-width preview rules (website/Finish.pudu marks player frames with data-player; website/template/public/main.css and main.js honor it).

## 2026-11-29 — Next-generation native surfaces and overlays (#9)

- Added `Box(Str, UInt32, UInt32, Node)`, `Toast(Str, Role)`, `Opacity(UInt32, Node)`, and `Canvas(UInt32, UInt32, Str)` to `PuduLangFui.Native.Node` and typed builders (`box`, `toast`, `opacity`, `canvas`) to `PuduLangFui.Native.Primitives`.
- Wired all four controls through `PuduLangFui.Native.Emulator`, `PuduLangFui.Constants.EmulatorEngine`, and `PuduLangFui.Constants.EmulatorAssets` so live edits render instantaneously across iOS, Android, and Web frames.
- Added the live `native-surfaces` preview in `website/NativePreviews.pudu` and `website/docs/native/surfaces.md`.

## 2026-11-29 — Split-pane interactive native device player (#7)

- Upgraded `PuduLangFui.Native.Emulator` with `player`, `playerDocument`, and `Platform.Web`, pairing a live-editable syntax-highlighted `App.pudu` code pane, Share/Copy/Reset controls, a collapsible timestamped Event Console drawer, bottom-right theme pill and `Android` / `iOS` / `Web` switcher, and instant live device previews.
- Added `PuduLangFui.Constants.EmulatorEngine` (`PuduPlayerEngine`): zero-dependency in-browser Pudu UI parser, evaluator, safe DOM projector, debounced `updateFiles` / `sendCodeChanges`, observable `addStateListener` / `addLogListener` / `getState`, inline syntax diagnostics, and serverless `#pudu=` URL hash sharing.
- Extracted player stylesheet into `PuduLangFui.Constants.EmulatorAssets` to preserve layer boundaries and file size limits.
- Deduplicated `website/NativePreviews.pudu` and wired every native documentation preview to `Emulator.playerDocument`.

## 2026-11-29 — Native mobile component suite and interactive device emulator (#5)

- Added `PuduLangFui.Native.Primitives`, `PuduLangFui.Native.Composites` (including virtualized `flatList`, navigation screens/sheets, and agent interface elements), and `PuduLangFui.Native.Emulator` for live interactive iOS and Android device previews in documentation.
- Registered `Native` in `tools/Layers/Catalog.pudu` as a pure layer and added `test/PuduLangFui/Native/NativeTest.pudu` plus `examples/NativeShowcase.pudu`.

## 2026-11-15 — Platform-style controls (#3)

- Nine controls added: stepper, segmented control, search field, chip, section header, toolbar, action sheet, image, and page control.
- Each sits on the spacing unit, with 44-pixel hit targets on coarse pointers.
- Only the stepper carries a script.
- Avatars no longer clip their status mark.
- Density units are whole pixels (3, 4, 5), switches and checks sit on the pixel grid, and fractional sizes in the looks are rounded.
- Shared look rules add keyboard focus where a part had none, pressed feedback on buttons, and a 44-pixel hit area on coarse pointers.
- The base layer smooths text and removes the tap highlight.
- Mutation testing runs weekly and on demand instead of on every pull request.

## 2026-11-14 — Core tree

- Core/Tree: the neutral tree with the building and styling chains; Button answers tree forms and its element functions are their web views, with every preview unchanged. Label, Badge, Separator, Switch, Checkbox, Progress, Input and Card answer tree forms too; the roles add Divider and Meter. Skeleton, Textarea, Kbd, AspectRatio, Slider, Toggle, Avatar and Empty answer tree forms; `Tree.noted` records meaning the web dress expresses another way; the roles add Range. Refs #1.

## 2026-11-14 — One tree, many presenters

- One tree, many presenters: components will answer a tree node that renders as HTML and, later, as platform controls ([[decisions/ADR-0013-one-tree-many-presenters]]). Refs #1.

## 2026-11-09 — Prerendered Create page and release readiness

- API sections list each declaration under its source comment.
- Code block copy falls back to the selection when the clipboard is refused, and shows an animated result.
- Browser tabs carry the product name.
- The generated theme binds its match result as `found`, so it no longer shadows its own function.
- The installation guide and README name the release version, which the compiler requires for a release that is only days old.
- The Create page is built whole: inspector, first preview, look, fonts, and data are in its HTML, and its script attaches to them without redrawing.
- Create's pickers are a styled listbox with keyboard movement and typeahead, replacing the browser's selects.
- Usage samples nest by two spaces, whatever the formatter's continuation depth.
- Each look's rules are split into runs short enough for one array literal, so the package parses on the published 0.1.3 compiler.

## 2026-11-09 — Parity pass

- Every component compared by slot and computed style against the design reference, open states included.
- Rebuilt carousel, combobox, code field, resizable panels, calendar caption, date picker, pagination parts, and toggle group. Menus and the command list move by keyboard.
- Sliders keep their fill on the thumb in both directions. Charts animate as they appear, and respect reduced motion.
- Base styles carry structure only; each look carries appearance, and the shared base layer resets boxes.
- The Create page is an inspector of its own design, on the site's theme.
- Agent elements share one disclosure from the trace, and their demonstrations read as conversations.
- The home page opens straight into the component mosaic.
- Code samples are coloured by language at build time, with Pudu painted the same way as the playground, and every preview arrives inside its page.
- Parent rows of the documentation tree open and close their section.
- The prompt reacts to focus rather than hover, send waits for text, and model pickers are menus.
- The site gained its own identity: a two-column hero, a broader mosaic that fades under a blur, solid phone menus with a backdrop, and a mark and icon of its own.

## 2026-11-09 — Initial system

- The vault, [[architecture/SPECIFICATION]], [[grammar/pudu]], the domain glossary, the seams, and the
  decisions.
- The style block domain, the seven-aspect theme, presets, and the contrast audit
  ([[decisions/ADR-0002-styles-beside-markup]], [[decisions/ADR-0005-seven-aspects]]).
- Every component, element, and block, on layered folders with kinds dispatched through tables
  ([[decisions/ADR-0007-factories-for-kinds]], [[decisions/ADR-0008-folders-are-layers]]).
- The generator and its source-tree registry ([[decisions/ADR-0006-source-tree-registry]]), and icons
  on demand ([[decisions/ADR-0010-icons-on-demand]]).
- The default look ([[decisions/ADR-0011-default-look]]), and the documentation site.
- Compiler faults found while building were reported as
  [pudu-lang#838](https://github.com/chrismichaelps/pudu-lang/issues/838) and
  [pudu-lang#839](https://github.com/chrismichaelps/pudu-lang/issues/839), and worked around
  ([[decisions/ADR-0009-flat-style-steps]]).
- Toast and drawer rebuilt to full behavior: measured stacking, timers, swipe, promise toasts, and
  pointer dragging with stops, nesting, and a shrinking page. Whole icon libraries install as modules
  ([[decisions/ADR-0010-icons-on-demand]]).
- Eight looks as generated rule tables, applied in their own layer ([[decisions/ADR-0012-looks-as-data]]).
- Charts redrawn: shaded columns, smooth monotone curves, and ring segments with separators.
- The sidebar opens as a drawer with an overlay at phone width and closes from its toggle, the overlay,
  or escape; the shortcut and the remembered state follow. Dialogs and sheets carry a close icon.
- Design codes and the Create page: style, colors, fonts, icons, radius, and menu choices with a live preview.
- Risk LOW: a new package with no callers. Depth is recorded on each module page.

## Referenced by

[[00-INDEX]] · [[handoffs/2026-12-05-pudu-0-1-4]]
