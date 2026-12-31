# Timeline Report

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Report Type**: `timeline`

---

## Overview

Displays records on a chronological timeline. Records are positioned along a time axis based on their start (and optionally end) datetime fields. Ideal for visualizing project schedules, event sequences, and any time-based data.

### Report Type Constraints

| Report Type | Base Field Requirement |
|---|---|
| Timeline | Start/end datetime must be `datetime` fields |

> **Important**: Timeline fields must be `datetime` type (not just `date`).

---

## DS Structure

```
timeline <report_link_name>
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
        display field = <display_field_link_name>
        start date = <start_datetime_field_link_name>
        end date = <end_datetime_field_link_name>    ← if configured
        template_config
        (
            source = "<template_name>"
            selectedlayout = "<layout_name>"
        )
    )

    custom actions ( ... )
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
> 7. `customlayouts`
>
> Timeline does NOT support `group by` or `conditional formatting`. Reordering blocks (e.g., placing `options` before `show all rows from`, `filters` after `sort by`, or `custom actions` before `options`) produces an invalid DS. Omit any block that does not apply, but never change the relative order of the blocks you do emit.

---

## Timeline-Specific Options

| Option | Type | Possible Values | Description | Required |
|---|---|---|---|---|
| `display field` | FieldRef | `<field_link_name>` — any field from the base form (typically a text/name field) | Field shown as timeline entry title | Yes |
| `start date` | FieldRef | `<datetime_field_link_name>` — must be a `datetime` type field | DateTime field for event start | Yes |
| `end date` | FieldRef | `<datetime_field_link_name>` — must be a `datetime` type field | DateTime field for event end | No |


---

## Supported Attribute Blocks

| Block | Description | Reference | Mandatory |
|---|---|---|---|
| Field Columns | Column definitions and display properties | [field-columns.md](./field-columns.md) | Yes |
| Filters & Sorting | Quick/custom filters and sorting | [filters-sorting.md](./filters-sorting.md) | No |
| Custom Actions | Row/header actions | [custom-actions.md](./custom-actions.md) | No |
| Views & Formatting | Quick/detail view layouts | [views-formatting.md](./views-formatting.md) | No |
| Custom Layouts | Templates and custom HTML layouts | [custom-layouts.md](./custom-layouts.md) | No |

> **Note**: Timeline reports do **not** support `group by` or `conditional formatting`.

> **⚠️ Mandatory**: All fields referenced in `filters` (quick filters), `custom filters` (criteria expressions), `sort by`, and the `options` block (including `display field`, `start date`, and `end date`) **must** exist in the field definition (`show all rows from` block). Any field used for the timeline's display, date positioning, filtering, or sorting that is not declared as a field column will result in an invalid DS.

> **⚠️ Mandatory**: The **ID** field is **not allowed** in `sort by` or `filters` blocks. Using the ID field for sorting or filtering will result in an invalid DS.

---

## Complete DS Example — Project Timeline

```
timeline Project_Timeline
{
    displayName = "Project Timeline"
    show all rows from Projects [Status != "Cancelled"]
    (
        Project_Name
        Project_Manager
        Start_DateTime
        End_DateTime
        Status
    )
    filters
    (
        Project_Manager
        Status
        "Active Projects" : (Status == "In Progress")
    )
    sort by
    (
        Start_DateTime ascending
    )
    options
    (
        display field = Project_Name
        start date = Start_DateTime
        end date = End_DateTime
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
| [Filters & Sorting](./filters-sorting.md) | Filters and sorting |
| [Custom Actions](./custom-actions.md) | Custom actions |
| [Custom Layouts](./custom-layouts.md) | Templates and custom HTML layouts |
| [Views & Formatting](./views-formatting.md) | Quick/detail views |

