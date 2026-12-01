# List / Spreadsheet Report

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Report Type**: `list` / `spreadsheet`

---

## Overview

The most common report type. Displays records in a tabular format with configurable columns. The **List** report provides a read-only tabular view, while the **Spreadsheet** variant enables inline editing of records directly within the grid — cell-level edit, copy/paste, cut/paste, undo/redo, autofill (drag a cell value to duplicate it across records), and deleting multiple records at once.

> **Note**: List and Spreadsheet are the **only** report types that support the `default` modifier. Other report types (calendar, timeline, kanban, map) cannot be set as the default report.

> **Note**: Spreadsheet supports freezing the first row/column so they stay visible while scrolling — but freezing the first column does **not** work if the report includes a `name` or `address` composite field.

### Report Type Constraints

| Report Type | Base Field Requirement |
|---|---|
| List | No special field requirement |
| Spreadsheet | No special field requirement |

---

## DS Structure

```
default list|spreadsheet <report_link_name>
{
    displayName = "<display_name>"
    template = <template_link_name>                ← if custom template assigned
    print template = <print_template_link_name>    ← if print template assigned — list only, NOT supported for spreadsheet

    show all rows from <form_link_name> [<criteria>]
    (
        <field column definitions>
        <inline custom actions>
    )

    filters ( ... )
    group by ( ... )                               ← list only, NOT supported for spreadsheet
    sort by ( ... )

    options
    (
        show approval process = true|false
        template_config
        (
            source = "<template_name>"
            selectedlayout = "<layout_name>"
        )
    )

    custom actions ( ... )
    conditional formatting ( ... )
    customlayouts ( ... )    ← if present: type keyword MUST be `custom`; if type is `custom`: this block MUST be present
}
```

> 🚨 **MANDATORY**: `quickview` and `detailview` blocks must be generated **only inside device configurations** (`web > reports > report <link_name>`, `phone > reports > report <link_name>`, `tablet > reports > report <link_name>`). They must **NOT** be placed directly inside the report definition. Each device (web, phone, tablet) has its own quick view and detail view layout, configured separately in the respective device block. See [Device Configuration](../devices/index.md) for the full device block structure.

> 🚨 **MANDATORY — Block order**: Inside the report definition, blocks MUST appear in the exact order shown in the [DS Structure](#ds-structure) above:
> 1. View attributes (`displayName`, `template`, `print template`)
> 2. `show all rows from <form> [criteria] ( ... )` (field columns + inline custom actions)
> 3. `filters`
> 4. `group by`
> 5. `sort by`
> 6. `options`
> 7. `custom actions`
> 8. `conditional formatting`
> 9. `customlayouts`
>
> Reordering blocks (e.g., placing `options` before `show all rows from`, `filters` after `sort by`, or `custom actions` before `options`) produces an invalid DS. Omit any block that does not apply, but never change the relative order of the blocks you do emit.
>
> **Note**: `print template` and `group by` are **List only** — neither is supported for `spreadsheet` reports.

---

## Key Properties

| Property | Type | Possible Values | Description | When Emitted |
|---|---|---|---|---|
| `displayName` | String | Any string (e.g., `"Employee Directory"`, `"Sales Report"`) | Display name of the report | When link name ≠ display name |
| `template` | LinkName | `<template_link_name>` — link name of an HTML template in the application | Custom HTML template for display | When template is assigned |
| `print template` | LinkName | `<print_template_link_name>` — link name of a print/PDF HTML template | HTML template for print/PDF output — **List only**, not supported for `spreadsheet` | When print template is assigned |
| `show all rows from` | FormRef | `<form_link_name>` optionally followed by `[<criteria>]` (e.g., `Employee_Registration [Status == "Active"]`) | Base form with optional filter criteria | Always |

---

## List / Spreadsheet-Specific Options

| Option | Type | Possible Values | Description | Applies To | Required |
|---|---|---|---|---|---|
| `show approval process` | Boolean | `true`, `false` | Show approval process status column. Default: `false` | List, Spreadsheet | No |

---

## Supported Attribute Blocks

The List/Spreadsheet report supports all standard report attribute blocks:

| Block | Description | Reference | Mandatory |
|---|---|---|---|
| Field Columns | Column definitions and display properties | [field-columns.md](./field-columns.md) | Yes |
| Filters & Sorting | Quick/custom filters, grouping (List only, not Spreadsheet), sorting | [filters-sorting.md](./filters-sorting.md) | No |
| Custom Actions | Row/header actions | [custom-actions.md](./custom-actions.md) | No |
| Views & Formatting | Quick/detail view, conditional formatting | [views-formatting.md](./views-formatting.md) | No |
| Custom Layouts | Templates and custom HTML layouts | [custom-layouts.md](./custom-layouts.md) | No |

> **⚠️ Mandatory**: All fields referenced in `filters` (quick filters), `custom filters` (criteria expressions), `group by`, and `sort by` blocks **must** exist in the field definition (`show all rows from` block). Any field used for filtering, grouping, or sorting that is not declared as a field column will result in an invalid DS.

> **⚠️ Mandatory**: The **ID** field is **not allowed** in `sort by` or `filters` blocks. Using the ID field for sorting or filtering will result in an invalid DS.

---

## Complete DS Example — Employee Directory

```
default list Employee_Directory
{
    displayName = "Employee Directory"
    template = Employee_Card_Template
    print template = Employee_Print_Template
    show all rows from Employee_Registration [Department != "Archived"]
    (
        Employee_Name as "Full Name"
        (
            islinkenabled = true
        )
        Email
        (
            encryption format = show first 3 characters
        )
        Department
        (
            display = total
        )
        Phone
        (
            displayformat = formattednumber
            linktodial = enable
        )
        Join_Date
        (
            displayformat = fulldate
        )
        custom action "Send Welcome Email"
        (
            workflow = WF_Send_Welcome
            show action for each record = true
            success message = "Welcome email sent successfully"
            condition = (Status == "New")
        )
    )
    filters
    (
        Department
        Status
        Join_Date
        "Active Only" : (Status == "Active")
        "Recent Hires" : (Join_Date in last 90 days)
    )
    group by
    (
        properties
        (
            display record count = true
        )
        Department ascending
    )
    sort by
    (
        Employee_Name ascending
    )
    options
    (
        template_config
        (
            source = "employee_card"
            selectedlayout = "card_layout"
        )
    )
    custom actions
    (
        "Export All"
        (
            workflow = WF_Export_Employees
            show action in view header = true
            execute action for collection of records
            success message = "Export initiated"
        )
    )
    conditional formatting
    (
        "Highlight Inactive"
        {
            condition = (Status == "Inactive")
            fields = [Employee_Name, Email, Department]
            format = "background-color:#FFE0E0"
        }
        "Highlight New"
        {
            condition = (Status == "New")
            fields = [Employee_Name]
            format = "background-color:#E0F0FF;font-weight:bold"
        }
    )
}
```

> **Note**: The `quickview` and `detailview` blocks for this report should be configured in the respective device blocks (web, phone, tablet). See [Device Configuration](../devices/index.md).

---

## Related Documents

| Document | Covers |
|---|---|
| [Reports -- DS Reference](./index.md) | Report types, attributes, critical rules |
| [Field Columns](./field-columns.md) | Column definitions, properties, aggregates |
| [Filters & Sorting](./filters-sorting.md) | Filters, grouping, and sorting |
| [Custom Actions](./custom-actions.md) | Custom actions |
| [Views & Formatting](./views-formatting.md) | Quick/detail views and conditional formatting |
| [Custom Layouts](./custom-layouts.md) | Templates and custom HTML layouts |
