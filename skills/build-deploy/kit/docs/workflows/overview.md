# Workflow & Functions Containers — DS Script Reference

This document describes the **two top-level blocks** emitted in a Zoho Creator
DS export: `functions { … }` and `workflow { … }`.  They are **peers** — both
appear at the root level of the script.

---

## 1  Top-level Structure

```
functions
{
    …
}

workflow
{
    …
}
```

`functions` is emitted **before** `workflow`.  Either block is omitted when the
application has no items of that type.

---

## 2  `workflow { }` — Output Structure

```
workflow
{
    form          { … }
    schedule      { … }
    approval      { … }
    blueprint     { … }
    batchworkflow { … }
    payment       { … }
    functions     { … }
}
```

Each child section is **omitted** when the application contains no workflows of
that type.

> ⚠️ **Per-file output:** the `workflow { … }` and child-section wrappers (`form`, `schedule`, `blueprint`, `batchworkflow`, `payment`, `functions`) appear only in monolithic single-file exports. Per-workflow files emit the bare named block — see each type's "Workflow File Skeleton" section.

### Section Summary

| Section         | When Emitted |
|-----------------|--------------|
| `form`          | Any form-event workflows exist |
| `functions`     | Report button workflows exist (`BUTTON_WORKFLOW` type 5, `type = functions`) — triggered by report custom actions |
| `schedule`      | Schedule automations exist |
| `approval`      | Approval processes exist |
| `blueprint`     | Blueprints exist |
| `batchworkflow` | Batch processes exist |
| `payment`       | Payment workflows exist |

---

## 3  `functions { }` — Custom Functions Block

The `functions` block is a **top-level peer** of `workflow`.  It contains all
standalone custom function definitions:

```
functions
{
    deluge
    {
        My_Function_1( args ) { … }
        My_Function_2( args ) { … }
    }
}
```

> **Only Deluge functions are supported.** Functions can also be written in Java and Node.js in
> Creator, but those languages are not supported yet: do not write `java { }` or `nodejs { }`
> blocks.

### Grouping Rules

| Export Mode | Grouping |
|-------------|----------|
| Patch / Copy-App export | Functions grouped by **language** (only `deluge` is supported for now) |
| Normal export | All functions placed under the default `deluge` namespace |

See [`functions.md`](functions.md) for the full reference.

---

## 4  Complete Sample

```
functions
{
    deluge
    {
        Send_Welcome_Email(userId) { … }
        Calculate_Tax(amount, rate) { … }
    }
}

workflow
{
    form
    {
        Create_Lead  { … }
        Update_Lead  { … }
    }

    schedule
    {
        Daily_Digest { … }
    }

    approval
    {
        Expense_Approval { … }
    }

    blueprint
    {
        Lead_Lifecycle { … }
    }

    batchworkflow
    {
        Nightly_Sync { … }
    }

    payment
    {
        Order_Payment { … }
    }

    functions
    {
        Approve_Task as "Approve Task"
        {
            type = functions
            form = Tasks
            execution type = for each record

            on start
            {
                actions
                {
                    …
                }
            }
        }
    }
}
```

---

## 5  Related Documents

| Document | Description |
|----------|-------------|
| [`formWorkflows.md`](formWorkflows.md) | Form-event workflow details |
| [`formButtonWorkflows.md`](formButtonWorkflows.md) | Form button workflow details (`on click` only) |
| [`reportButtonWorkflows.md`](reportButtonWorkflows.md) | Report button workflow details (`type = functions`, `on start`, custom actions) |
| [`schedule.md`](schedule.md) | Schedule / date-based workflow details |
| [`approval.md`](approval.md) | Approval workflow details |
| [`blueprint.md`](blueprint.md) | Blueprint workflow details |
| [`batch_workflow.md`](batch_workflow.md) | Batch workflow details |
| [`payment.md`](payment.md) | Payment workflow details |
| [`functions.md`](functions.md) | Custom functions details |
| [`tasks.md`](tasks.md) | Shared task / action reference |
