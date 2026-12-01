# Kanban Report

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Report Type**: `kanban`

---

## Overview

Displays records as cards grouped in columns by a dropdown, radio, or lookup field. Ideal for workflow management, status tracking, and any scenario where records progress through defined stages or categories.

### Report Type Constraints

| Report Type | Base Field Requirement |
|---|---|
| Kanban | Group field must be a `dropdown`, `radio`, or `lookup` field |

> **Constraint**: The `display field` must be a **dropdown (picklist)**, **radio**, or **lookup** type field.

---

## DS Structure

```
kanban <report_link_name>
{
    displayName = "<display_name>"
    template = <template_link_name>                ← if custom template assigned
    print template = <print_template_link_name>    ← if print template assigned

    show all rows from <form_link_name> [<criteria>]
    (
        <field column definitions>
    )

    filters ( ... )
    sort by ( ... )

    options
    (
        display field = <kanban_group_field_link_name>
        emptycolumn = "<empty_category_name>"        ← if configured
        othercolumn = "<other_category_name>"         ← if configured
        filter type = lookupcriteria|customcriteria|manual
        filter criteria = [<criteria>]                 ← if filter type = customcriteria
        sort order = ascending|descending|custom
        record count = enable                          ← if enabled
        template_config
        (
            source = "<template_name>"
            selectedlayout = "<layout_name>"
        )
    )

    custom actions ( ... )
    conditional formatting ( ... )
    customlayouts ( ... )
}
```

> 🚨 **MANDATORY**: `quickview` and `detailview` blocks must be generated **only inside device configurations** (`web > reports > report <link_name>`, `phone > reports > report <link_name>`, `tablet > reports > report <link_name>`). They must **NOT** be placed directly inside the report definition. Each device (web, phone, tablet) has its own quick view and detail view layout, configured separately in the respective device block. See [Device Configuration](../devices/index.md) for the full device block structure.

> 🚨 **MANDATORY — Block order**: Inside the report definition, blocks MUST appear in the exact order shown in the [DS Structure](#ds-structure) above:
> 1. View attributes (`displayName`, `template`, `print template`)
> 2. `show all rows from <form> [criteria] ( ... )` (field columns)
> 3. `filters`
> 4. `sort by`
> 5. `options`
> 6. `custom actions`
> 7. `conditional formatting`
> 8. `customlayouts`
>
> Kanban does NOT support `group by`. Reordering blocks (e.g., placing `options` before `show all rows from`, `filters` after `sort by`, or `custom actions` before `options`) produces an invalid DS. Omit any block that does not apply, but never change the relative order of the blocks you do emit.

---

## Kanban-Specific Options

| Option | Type | Possible Values | Description | Required |
|---|---|---|---|---|
| `display field` | FieldRef | `<dropdown_or_radio_or_lookup_field_link_name>` — must be a **dropdown (picklist)**, **radio**, or **lookup** field | Dropdown/Radio/Lookup field for column grouping | Yes |
| `emptycolumn` | String | Any string up to 240 characters (e.g., `"Unassigned"`, `"No Status"`, `"Uncategorized"`) | Label for the "no value" column — **hidden by default**; setting this label shows the column | No |
| `othercolumn` | String | Any string up to 240 characters (e.g., `"Other"`, `"Miscellaneous"`) | Label for the "deleted choice" column — **dropdown/radio-based kanban only** (not applicable to lookup-based kanban); keeps records whose selected choice was later removed from the field visible. Hidden by default; setting this label shows the column | No |
| `filter type` | Enum | `lookupcriteria`, `customcriteria`, `manual` — see [Filter Type Values](#kanban-filter-type-values) | Type of category filtering. `lookupcriteria` and `customcriteria` are **lookup-based kanban only**; dropdown/radio-based kanban only supports `manual` | No |
| `filter criteria` | Criteria | `[<criteria_expression>]` — e.g., `[Status != "Archived"]` — required when `filter type = customcriteria` | Filter criteria expression | Conditional |
| `sort order` | Enum | `ascending`, `descending`, `custom` — see [Sort Order Values](#kanban-sort-order-values) | Sort order for kanban columns | No |
| `record count` | Enum | `enable` | Show record count per column. Omit to disable | No |

---

### Kanban Filter Type Values

| Value | Description | Applies To |
|---|---|---|
| `lookupcriteria` | Filter categories using the lookup field's own criteria | Lookup-based kanban only |
| `customcriteria` | Filter categories using a custom criteria expression (requires `filter criteria`) | Lookup-based kanban only |
| `manual` | Manually select which categories to display — choices for dropdown/radio, records for lookup | Dropdown, radio, and lookup-based kanban |

### Kanban Sort Order Values

| Value | Description |
|---|---|
| `ascending` | Sort kanban columns in ascending order |
| `descending` | Sort kanban columns in descending order |
| `custom` | Use a custom column ordering |

---

## Supported Attribute Blocks

| Block | Description | Reference | Mandatory |
|---|---|---|---|
| Field Columns | Column definitions and display properties | [field-columns.md](./field-columns.md) | Yes |
| Filters & Sorting | Quick/custom filters and sorting | [filters-sorting.md](./filters-sorting.md) | No |
| Custom Actions | Row/header actions | [custom-actions.md](./custom-actions.md) | No |
| Views & Formatting | Quick/detail view, conditional formatting | [views-formatting.md](./views-formatting.md) | No |
| Custom Layouts | Templates and custom HTML layouts | [custom-layouts.md](./custom-layouts.md) | No |

> **Note**: Kanban reports do **not** support `group by`.

> **⚠️ Mandatory**: All fields referenced in `filters` (quick filters), `custom filters` (criteria expressions), `sort by`, and the `options` block (including `display field` and any field used inside `filter criteria`) **must** exist in the field definition (`show all rows from` block). Any field used for grouping, filtering, or sorting that is not declared as a field column will result in an invalid DS.

> **⚠️ Mandatory**: The **ID** field is **not allowed** in `sort by` or `filters` blocks. Using the ID field for sorting or filtering will result in an invalid DS.

---

## Complete DS Example — Task Board

```
kanban Task_Board
{
    displayName = "Task Board"
    show all rows from Tasks
    (
        Task_Name
        Assigned_To
        Priority
        Due_Date
        Status
    )
    filters
    (
        Assigned_To
        Priority
        "Overdue" : (Due_Date < zoho.currentdate && Status != "Done")
    )
    sort by
    (
        Priority descending
        Due_Date ascending
    )
    options
    (
        display field = Status
        emptycolumn = "Unassigned"
        othercolumn = "Other"
        filter type = manual
        sort order = ascending
        record count = enable
    )
    conditional formatting
    (
        "High Priority"
        {
            condition = (Priority == "High")
            fields = [Task_Name, Priority]
            format = "border-left:4px solid #FF0000"
        }
    )
}
```

---

## Related Documents

| Document | Covers |
|---|---|
| [Reports -- DS Reference](./index.md) | Report types, attributes, critical rules |
| [Field Columns](./field-columns.md) | Column definitions, properties, aggregates |
| [Filters & Sorting](./filters-sorting.md) | Filters and sorting |
| [Custom Actions](./custom-actions.md) | Custom actions |
| [Custom Layouts](./custom-layouts.md) | Templates and custom HTML layouts |
| [Views & Formatting](./views-formatting.md) | Quick/detail views and conditional formatting |

