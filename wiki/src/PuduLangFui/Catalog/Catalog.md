---
type: module
path: "@root/src/PuduLangFui/Catalog/Catalog.pudu"
fidelity: Active
subsystem: "[[subsystems/Styling]]"
grammar: "[[grammar/pudu]]"
depth_score: 1.0
depth_status: DEEP
depth_basis: computed from line counts, callers, and suite coverage
tags: [module, deep]
aliases: [PuduLangFui.Catalog.Catalog]
---

# PuduLangFui.Catalog.Catalog

## Purpose

Every style block the package ships, so a program using the package whole need not list them.

## Interface

### Signatures

```pudu
export fn all() -> Array[Css.Block]
```

### Linkage

- **Requires:** [[src/PuduLangFui/Blocks/Dashboard]] · [[src/PuduLangFui/Blocks/Login]] · [[src/PuduLangFui/Blocks/Pricing]] · [[src/PuduLangFui/Blocks/Settings]] · [[src/PuduLangFui/Blocks/Signup]] · [[src/PuduLangFui/Components/Composites/AlertDialog]] · [[src/PuduLangFui/Components/Composites/Attachment]] · [[src/PuduLangFui/Components/Composites/Breadcrumb]] · [[src/PuduLangFui/Components/Composites/Calendar]] · [[src/PuduLangFui/Components/Composites/Carousel]] · [[src/PuduLangFui/Components/Composites/Chip]] · [[src/PuduLangFui/Components/Composites/CodeBlock]] · [[src/PuduLangFui/Components/Composites/Combobox]] · [[src/PuduLangFui/Components/Composites/ContextMenu]] · [[src/PuduLangFui/Components/Composites/Dialog]] · [[src/PuduLangFui/Components/Composites/Drawer]] · [[src/PuduLangFui/Components/Composites/DropdownMenu]] · [[src/PuduLangFui/Components/Composites/Field]] · [[src/PuduLangFui/Components/Composites/InputGroup]] · [[src/PuduLangFui/Components/Composites/InputOtp]] · [[src/PuduLangFui/Components/Composites/Message]] · [[src/PuduLangFui/Components/Composites/MessageScroller]] · [[src/PuduLangFui/Components/Composites/NavigationMenu]] · [[src/PuduLangFui/Components/Composites/Pagination]] · [[src/PuduLangFui/Components/Composites/SearchField]] · [[src/PuduLangFui/Components/Composites/Select]] · [[src/PuduLangFui/Components/Composites/Sheet]] · [[src/PuduLangFui/Components/Composites/Spinner]] · [[src/PuduLangFui/Components/Composites/Stepper]] · [[src/PuduLangFui/Components/Composites/Toast]] · [[src/PuduLangFui/Components/Composites/ToggleGroup]] · [[src/PuduLangFui/Components/Composites/Trace]] · [[src/PuduLangFui/Components/Patterns/Chart]] · [[src/PuduLangFui/Components/Patterns/Command]] · [[src/PuduLangFui/Components/Patterns/DataTable]] · [[src/PuduLangFui/Components/Patterns/DatePicker]] · [[src/PuduLangFui/Components/Patterns/Form]] · [[src/PuduLangFui/Components/Patterns/Menubar]] · [[src/PuduLangFui/Components/Patterns/Questionnaire]] · [[src/PuduLangFui/Components/Patterns/Sidebar]] · [[src/PuduLangFui/Components/Composites/Accordion]] · [[src/PuduLangFui/Components/Composites/ActionSheet]] · [[src/PuduLangFui/Components/Primitives/Alert]] · [[src/PuduLangFui/Components/Primitives/AspectRatio]] · [[src/PuduLangFui/Components/Primitives/Avatar]] · [[src/PuduLangFui/Components/Primitives/Badge]] · [[src/PuduLangFui/Components/Primitives/Bubble]] · [[src/PuduLangFui/Components/Primitives/Button]] · [[src/PuduLangFui/Components/Primitives/ButtonGroup]] · [[src/PuduLangFui/Components/Primitives/Card]] · [[src/PuduLangFui/Components/Primitives/Checkbox]] · [[src/PuduLangFui/Components/Primitives/Collapsible]] · [[src/PuduLangFui/Components/Primitives/Direction]] · [[src/PuduLangFui/Components/Primitives/Effects]] · [[src/PuduLangFui/Components/Primitives/Empty]] · [[src/PuduLangFui/Components/Primitives/HoverCard]] · [[src/PuduLangFui/Components/Primitives/Icon]] · [[src/PuduLangFui/Components/Primitives/Image]] · [[src/PuduLangFui/Components/Primitives/Input]] · [[src/PuduLangFui/Components/Primitives/Item]] · [[src/PuduLangFui/Components/Primitives/Kbd]] · [[src/PuduLangFui/Components/Primitives/Label]] · [[src/PuduLangFui/Components/Primitives/Marker]] · [[src/PuduLangFui/Components/Primitives/NativeSelect]] · [[src/PuduLangFui/Components/Primitives/PageControl]] · [[src/PuduLangFui/Components/Primitives/Popover]] · [[src/PuduLangFui/Components/Primitives/Progress]] · [[src/PuduLangFui/Components/Primitives/RadioGroup]] · [[src/PuduLangFui/Components/Primitives/Resizable]] · [[src/PuduLangFui/Components/Primitives/ScrollArea]] · [[src/PuduLangFui/Components/Primitives/SectionHeader]] · [[src/PuduLangFui/Components/Primitives/SegmentedControl]] · [[src/PuduLangFui/Components/Primitives/Separator]] · [[src/PuduLangFui/Components/Primitives/Skeleton]] · [[src/PuduLangFui/Components/Primitives/Slider]] · [[src/PuduLangFui/Components/Primitives/Switch]] · [[src/PuduLangFui/Components/Primitives/Table]] · [[src/PuduLangFui/Components/Primitives/Tabs]] · [[src/PuduLangFui/Components/Primitives/Textarea]] · [[src/PuduLangFui/Components/Primitives/Toggle]] · [[src/PuduLangFui/Components/Primitives/Toolbar]] · [[src/PuduLangFui/Components/Primitives/Tooltip]] · [[src/PuduLangFui/Components/Primitives/Typeset]] · [[src/PuduLangFui/Components/Primitives/Typography]] · [[src/PuduLangFui/Domain/Css]] · [[src/PuduLangFui/Elements/ChainOfThought]] · [[src/PuduLangFui/Elements/Chat]] · [[src/PuduLangFui/Elements/Checkpoint]] · [[src/PuduLangFui/Elements/Confirmation]] · [[src/PuduLangFui/Elements/Context]] · [[src/PuduLangFui/Elements/FileTree]] · [[src/PuduLangFui/Elements/InlineCitation]] · [[src/PuduLangFui/Elements/ModelSelector]] · [[src/PuduLangFui/Elements/Plan]] · [[src/PuduLangFui/Elements/PromptInput]] · [[src/PuduLangFui/Elements/Queue]] · [[src/PuduLangFui/Elements/Reasoning]] · [[src/PuduLangFui/Elements/Sources]] · [[src/PuduLangFui/Elements/StackTrace]] · [[src/PuduLangFui/Elements/Subagent]] · [[src/PuduLangFui/Elements/Suggestion]] · [[src/PuduLangFui/Elements/Task]] · [[src/PuduLangFui/Elements/Terminal]] · [[src/PuduLangFui/Elements/TestResults]] · [[src/PuduLangFui/Elements/Tool]] · [[src/PuduLangFui/Elements/Turn]] · [[src/PuduLangFui/Components/Primitives/Banner]] · [[src/PuduLangFui/Components/Primitives/Rating]] · [[src/PuduLangFui/Components/Primitives/Stat]] · [[src/PuduLangFui/Components/Composites/FileUpload]] · [[src/PuduLangFui/Components/Composites/Timeline]]

## Algorithm

1. One array holding each component's `style()`.

## Negative Logic (Prohibited Paths)

- ❌ Do not import from `Cli`.

## Edge Cases

- Blocks of unused components cost nothing at render, because a page keeps only what it uses.

## Depth

DEPTH 1.0 (DEEP). Part of [[subsystems/Styling]], under [[grammar/pudu]].

## Grill Log

- **Q:** Build this list dynamically?
  **A:** The language has no reflection over modules. _Rationale:_ the catalog suite compares it against the source tree. _Rejected:_ a generated file with no check.

## Referenced by

[[src/PuduLangFui/Catalog/_MOC]]
