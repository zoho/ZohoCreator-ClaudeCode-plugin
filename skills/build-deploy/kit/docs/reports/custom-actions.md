# Custom Actions

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Applies To**: All report types

---

## Overview

Custom actions have three distinct parts:

1. **Report definition** — Inside the report block (`reports { list ... { } }`). Declares the action name, workflow, and flags.
2. **Device placement** — Inside device blocks (`web { }`, `phone { }`, `tablet { }`). Specifies which gesture or menu context surfaces the action on that device.
3. **Report workflow** — A standalone workflow block invoked by the action. Contains the Deluge logic executed when the action is triggered.

---

## Part 1: Report Definition

There are two ways to declare a custom action inside a report block. Both can coexist in the same report.

### General Syntax

Every action definition block supports the following keys:

```
"<action_name>"
(
    workflow = <workflow_link_name>
    show action in view header = true
    show action in edit record menu = true
    execute action for collection of records
    condition = (<condition_expression>)
    confirmation before execution
    (
        message for individual record = "<message>"
        confirm button text = "<confirm_label>"
        cancel button text = "<cancel_label>"
    )
)
```

| Key | Required | Applies when |
| --- | -------- | ------------ |
| `workflow` | Mandatory | Always. |
| `show action in view header = true` | Conditional | Detail View Header and For Multiple Records (Quick View) cases. |
| `show action in edit record menu = true` | Conditional | Report buttons and For Single Record (Three-Dot Menu) cases. |
| `execute action for collection of records` | Conditional | For Multiple Records — Entire Selection (bulk execution) case only. |
| `condition` | Optional | Filters which records the action applies to. See [filters-sorting.md](./filters-sorting.md) for syntax. |
| `confirmation before execution` | Optional | Omit the entire block to skip confirmation. If present, all three sub-keys must be included together. |

`confirmation before execution` sub-keys:

| Sub-key | Description |
| ------- | ----------- |
| `message for individual record` | Prompt shown to the user before execution. |
| `confirm button text` | Label on the confirm button. |
| `cancel button text` | Label on the cancel button. |

---

### Type 1 — Inline Button (per row)

Declared **inside** `show all rows from <form> (...)` alongside field columns. Renders as a visible button and can be present in both QuickView and DetailView. Identified by the presence of `column header`.

```
reports
{
    default list <report_link_name>
    {
        displayName = "<Report Display Name>"
        show all rows from <form_link_name>
        (
            <Field_1>
            <Field_2>
            custom action "<action_name>"
            (
                workflow = <workflow_link_name>
                show action in edit record menu = true
                column header = "<column_header_label>"
            )
        )
    }
}
```

Multiple inline buttons can be defined together inside the same `show all rows` block.

---

### Type 2 — Gesture / Menu Action

Declared in a separate `custom actions (...)` block **outside** `show all rows`, at the report level. Does not render as a visible column — triggered through gestures (click, right-click, swipe) or menus as configured in the device placement blocks (Part 2).

```
reports
{
    default list <report_link_name>
    {
        displayName = "<Report Display Name>"
        show all rows from <form_link_name>
        (
            <Field_1>
            <Field_2>
        )
        custom actions
        (
            "<action_name>"
            (
                workflow = <workflow_link_name>
                show action in edit record menu = true
            )
        )
    }
}
```

Multiple gesture actions can be listed inside the same `custom actions` block.

Both types can coexist in the same report — inline buttons go inside `show all rows (...)` and gesture actions go in the sibling `custom actions (...)` block:

```
reports
{
    default list <report_link_name>
    {
        displayName = "<Report Display Name>"
        show all rows from <form_link_name>
        (
            <Field_1>
            <Field_2>
            custom action "<inline_button_action>"        >> visible button column
            (
                workflow = <workflow_link_name_1>
                show action in edit record menu = true
                column header = "<column_header_label>"
            )
        )
        custom actions                                    >> gesture/menu actions
        (
            "<gesture_action_1>"
            (
                workflow = <workflow_link_name_2>
                show action in edit record menu = true
            )
            "<gesture_action_2>"
            (
                workflow = <workflow_link_name_3>
                show action in view header = true
            )
            "<gesture_action_3>"
            (
                workflow = <workflow_link_name_4>
            )
        )
    }
}
```

---

## Part 2: Device Placement

Actions defined in Part 1 are referenced by their display names inside device-specific blocks. The placement controls which gesture or menu context surfaces each action.

Device-specific syntax is documented in separate files:

- [Web placement](./custom-actions-placement-web.md)
- [Phone placement](./custom-actions-placement-phone.md)
- [Tablet placement](./custom-actions-placement-tablet.md)

---

## Part 3: Report Workflow

> Full reference: [reportButtonWorkflows.md](../workflows/reportButtonWorkflows.md)

Report button workflows are placed inside `workflow { functions { } }`. Every workflow linked from a custom action must have `type = functions`, a `form` pointing to the base form of the report, and an `execution type` that matches how the action runs.

### Syntax

```
<workflow_link_name> as "<Display Name>"
{
    type = functions
    form = <form_link_name>
    execution type = for each record | collection of records

    on start
    {
        actions
        {
            // Possibility 1 — call an existing function directly
            thisapp.<Function_Link_Name>(args);

            // Possibility 2 — inline Deluge enclosed in on click
            on click
            (
                …deluge statements…
            )
        }
    }
}
```

### Key rules

- `type` is always `functions`.
- `form` is the **base form link name** of the report — not the report link name.
- `execution type = for each record` — workflow runs once per selected record.
- `execution type = collection of records` — workflow runs once for the entire selection. Use this when the Part 1 definition includes `execute action for collection of records`.
- Only the `on start` event block is valid. No other events (`on success`, `on load`, etc.).
- Inside `actions`, Deluge code must be wrapped in `on click ( … )`. Direct function calls (`thisapp.Fn(args)`) do not need a wrapper.

### DS placement

```
workflow
{
    functions
    {
        <workflow_link_name> as "<Display Name>"
        {
            type = functions
            form = <form_link_name>
            execution type = for each record

            on start
            {
                actions
                {
                    on click
                    (
                        …deluge statements…
                    )
                }
            }
        }
    }
}
```

---

## Agent Generation Rules

### Part 1 — Declaration

- Always include `workflow = <workflow_link_name>` for every action.
- Declare an inline button using `custom action "<name>" (...)` **inside** `show all rows (...)`. Must include `column header = "<label>"`.
- Declare all other actions (gestures, menus) using `"<name>" (...)` inside a `custom actions (...)` block that is a **sibling** to `show all rows`.
- `condition` is optional. See [filters-sorting.md](./filters-sorting.md) for syntax.
- `confirmation before execution` is optional. If included, all three sub-keys (`message for individual record`, `confirm button text`, `cancel button text`) must be present together — never partial.

### Part 2 — Context → Flag → Placement

For each intended action context, use the table below to determine the correct Part 1 flag and Part 2 placement.

| Device | View | Context | Part 1 flag | Part 2 placement |
| ------ | ---- | ------- | ----------- | ---------------- |
| Web | QuickView | Report Button | `show action in edit record menu = true` | `quickview > layout > datablock1 > fields` |
| Web | QuickView | On Click | *(none)* | `quickview > action > on click` — only one action allowed |
| Web | QuickView | On Right Click | *(none)* | `quickview > action > on right click` alongside `Edit`, `Delete`, `Duplicate`, `View Record` |
| Web | QuickView | For Single Record | `show action in edit record menu = true` | `quickview > menu > record` alongside `Edit`, `Duplicate`, `Delete` |
| Web | QuickView | For Multiple Records (each) | `show action in view header = true` | `quickview > menu > header` alongside `Edit`, `Duplicate`, `Delete` |
| Web | QuickView | For Multiple Records (bulk) | `show action in view header = true` + `execute action for collection of records` | `quickview > menu > header` alongside `Edit`, `Duplicate`, `Delete` |
| Web | DetailView | Report Button | `show action in edit record menu = true` | `detailview > layout > datablock1 > fields` |
| Web | DetailView | Detail View Header | `show action in view header = true` | `detailview > menu > header` alongside `Edit`, `Duplicate`, `Delete` |
| Phone | QuickView | On Tap | *(none)* | `quickview > action > on tap` alongside `View Record` |
| Phone | QuickView | On Long Press | *(none)* | `quickview > action > on long press` alongside `Edit`, `Delete`, `Duplicate`, `View Record` |
| Phone | QuickView | On Left Swipe | *(none)* | `quickview > action > on left swipe` |
| Phone | QuickView | On Right Swipe | *(none)* | `quickview > action > on right swipe` |
| Phone | QuickView | For Single Record | `show action in edit record menu = true` | `quickview > menu > record` alongside `Edit`, `Duplicate`, `Delete` |
| Phone | QuickView | For Multiple Records | `show action in view header = true` | `quickview > menu > header` alongside `Edit`, `Duplicate`, `Delete` |
| Phone | QuickView | Report Button | *(not supported)* | — |
| Phone | DetailView | Report Button | `show action in edit record menu = true` | `detailview > layout > datablock1 > fields` |
| Phone | DetailView | Detail View Header | `show action in view header = true` | `detailview > menu > header` alongside `Edit`, `Duplicate`, `Delete` |
| Tablet | QuickView | Report Button | `show action in edit record menu = true` | `quickview > layout > datablock1 > fields` |
| Tablet | QuickView | On Tap | *(none)* | `quickview > action > on tap` alongside `View Record` |
| Tablet | QuickView | On Long Press | *(none)* | `quickview > action > on long press` alongside `Edit`, `Delete`, `Duplicate`, `View Record` |
| Tablet | QuickView | On Left Swipe | *(none)* | `quickview > action > on left swipe` |
| Tablet | QuickView | On Right Swipe | *(none)* | `quickview > action > on right swipe` |
| Tablet | QuickView | For Single Record | `show action in edit record menu = true` | `quickview > menu > record` alongside `Edit`, `Duplicate`, `Delete` |
| Tablet | QuickView | For Multiple Records | `show action in view header = true` | `quickview > menu > header` alongside `Edit`, `Duplicate`, `Delete` |
| Tablet | DetailView | Report Button | `show action in edit record menu = true` | `detailview > layout > datablock1 > fields` |
| Tablet | DetailView | Detail View Header | `show action in view header = true` | `detailview > menu > header` alongside `Edit`, `Duplicate`, `Delete` |

### Part 3 — Workflow

- Workflow `type` is always `functions`. Never use `report_action` or `form`.
- `form` must be the **base form link name** of the report, not the report link name.
- Set `execution type = for each record` for all single-record actions.
- Set `execution type = collection of records` only when the Part 1 definition includes `execute action for collection of records`.
- Place all report button workflows inside `workflow { functions { } }`.
- Use only the `on start` event block. No other events are valid.
- Inline Deluge must be enclosed in `on click ( … )` inside `actions`. Direct function calls (`thisapp.Fn(args)`) do not need a wrapper.

### Structure rules

- Inside `quickview (...)`: `layout`, `menu`, and `action` are siblings — include only the blocks that have actions.
- Inside `detailview (...)`: `layout` and `menu` are siblings.
- The `confirmation before execution` block must include all three sub-keys (`message for individual record`, `confirm button text`, `cancel button text`) or be omitted entirely.
- System actions (`Edit`, `Duplicate`, `Delete`, `View Record`) must be listed alongside custom actions in every menu or action context where the examples show them.
- Never add report buttons to `phone > quickview > layout`.

---

## Quick Reference: Placement vs. Definition Flags

| Placement context                                  | Part 1 flag required                                                             | Runs on          |
| -------------------------------------------------- | -------------------------------------------------------------------------------- | ---------------- |
| `web > quickview > layout > datablock`             | *(inline button — `custom action "..."` inside `show all rows`)*                 | Single record    |
| `web > quickview > action > on click`              | *(no flag required)*                                                             | Single record    |
| `web > quickview > action > on right click`        | *(no flag required)*                                                             | Single record    |
| `web > quickview > menu > record`                  | `show action in edit record menu = true`                                         | Single record    |
| `web > quickview > menu > header`                  | `show action in view header = true`                                              | Each selected    |
| `web > quickview > menu > header` (bulk)           | `show action in view header = true` + `execute action for collection of records` | Entire selection |
| `web > detailview > layout > datablock`            | *(inline button — `custom action "..."` inside `show all rows`)*                 | Single record    |
| `web > detailview > menu > header`                 | `show action in view header = true`                                              | Single record    |
| `phone > quickview > action > on tap`              | *(no flag required)*                                                             | Single record    |
| `phone > quickview > action > on long press`       | *(no flag required)*                                                             | Single record    |
| `phone > quickview > action > on left swipe`       | *(no flag required)*                                                             | Single record    |
| `phone > quickview > action > on right swipe`      | *(no flag required)*                                                             | Single record    |
| `phone > quickview > menu > record`                | `show action in edit record menu = true`                                         | Single record    |
| `phone > quickview > menu > header`                | `show action in view header = true`                                              | Each selected    |
| `phone > detailview > layout > datablock`          | *(inline button — not available in phone QuickView)*                             | Single record    |
| `phone > detailview > menu > header`               | `show action in view header = true`                                              | Single record    |
| `tablet > quickview > layout > datablock`          | *(inline button — available in tablet QuickView)*                                | Single record    |
| `tablet > quickview > action > on tap`             | *(no flag required)*                                                             | Single record    |
| `tablet > quickview > action > on long press`      | *(no flag required)*                                                             | Single record    |
| `tablet > quickview > action > on left swipe`      | *(no flag required)*                                                             | Single record    |
| `tablet > quickview > action > on right swipe`     | *(no flag required)*                                                             | Single record    |
| `tablet > quickview > menu > record`               | `show action in edit record menu = true`                                         | Single record    |
| `tablet > quickview > menu > header`               | `show action in view header = true`                                              | Each selected    |
| `tablet > detailview > layout > datablock`         | *(inline button)*                                                                | Single record    |
| `tablet > detailview > menu > header`              | `show action in view header = true`                                              | Single record    |