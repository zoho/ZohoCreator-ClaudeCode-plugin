# Workflow Documentation - DS Script Reference

This folder contains per-component documentation for the **workflow** section of the Zoho Creator DS (Deluge Script) export. Each file covers one workflow type or cross-cutting concern.

Each workflow file contains just one bare named workflow block (e.g., `<Name> as "<Display>" { ... }`) — never the outer `workflow { }` or sub-section (`form`, `schedule`, …) wrapper. See each type's "Workflow File Skeleton" section.

## File Index

> **IMPORTANT**: You MUST ReadDoc the specific workflow type page before writing any workflow file. The summaries below are NOT enough -- each page contains required syntax details, event types, and constraints.

| File | Covers |
|------|--------|
| [`overview.md`](overview.md) | **MUST ReadDoc** -- Top-level `workflow { }` and `functions { }` containers |
| [`formWorkflows.md`](formWorkflows.md) | **MUST ReadDoc** -- Form-event workflows (includes stateless button workflows) |
| [`formButtonWorkflows.md`](formButtonWorkflows.md) | **MUST ReadDoc** -- Form button workflows (`on click`, `button` attribute) |
| [`reportButtonWorkflows.md`](reportButtonWorkflows.md) | **MUST ReadDoc** -- Report button workflows (`BUTTON_WORKFLOW` type 5) |
| [`schedule.md`](schedule.md) | **MUST ReadDoc** -- Schedule / date-based workflows |
| [`approval.md`](approval.md) | **MUST ReadDoc** -- Approval process workflows |
| [`blueprint.md`](blueprint.md) | **MUST ReadDoc** -- Blueprint state-machine workflows |
| [`batch_workflow.md`](batch_workflow.md) | **MUST ReadDoc** -- Batch / bulk-processing workflows |
| [`payment.md`](payment.md) | **MUST ReadDoc** -- Payment-event workflows |
| [`functions.md`](functions.md) | **MUST ReadDoc** -- Custom functions |
| [`tasks.md`](tasks.md) | **MUST ReadDoc** -- All task / action macros (sendmail, invokeurl, etc.) |

## Quick Reference - Top-level Blocks

| Block | Description |
|-------|-------------|
| `functions { }` | Standalone custom function definitions (Deluge only; Java and Node.js functions are not supported yet) |
| `workflow { }` | All automation workflows |

## Quick Reference - Workflow Sections (inside `workflow { }`)

| Section | Supported | Contains |
|---------|-----------|----------|
| `form` | Yes | Form-event workflows (type 1) and form button workflows — a.k.a. stateless button workflows, type 6, **stateless forms only** |
| `functions` | Yes | Report button workflows — `BUTTON_WORKFLOW` (type 5, `type = functions`), triggered by report custom actions |
| `schedule` | Yes | Schedule / date-based workflows |
| `approval` | Yes | Approval process workflows |
| `blueprint` | Yes | Blueprint state-machine workflows |
| `batchworkflow` | Yes | Batch / bulk-processing workflows |
| `payment` | Yes | Payment-event workflows |
