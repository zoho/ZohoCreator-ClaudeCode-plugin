# Calendar Report

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Report Type**: `calendar`

---

## Overview

Displays records on a calendar based on date/datetime fields. Records appear as entries on the calendar, positioned by their start (and optionally end) date fields. Supports month, week, and day display modes.

Supports searching, filtering, and exporting (subform and composite fields need special handling on export). Month view displays a maximum of 5,000 records at a time.

### Report Type Constraints

| Report Type | Base Field Requirement |
|---|---|
| Calendar | Start date must be a `date` or `datetime` field |

---

## DS Structure

```
calendar <report_link_name>
{
    displayName = "<display_name>"
    template = <template_link_name>                ← if custom template assigned
    print template = <print_template_link_name>    ← if print template assigned

    show all rows from <form_link_name> [<criteria>]
    (
        <field column definitions>
    )

    filters ( ... )
    group by ( ... )

    options
    (
        display type = month|week|day
        week start day = sunday|monday|tuesday|wednesday|thursday|friday|saturday
        display field = <display_field_link_name>
        start date = <start_date_field_link_name>
        end date = <end_date_field_link_name>       ← if configured
        default date
        (
            value = "<dd-MM-yyyy>"                   ← if specific date
            day   = Today|Yesterday|Tomorrow         ← if relative date
            month = Currentmonth|Lastmonth|Nextmonth
            year  = Currentyear|Lastyear|Nextyear
        )
        template_config
        (
            source = "<template_name>"
            selectedlayout = "<layout_name>"
        )
    )

    custom actions ( ... )
    conditional formatting ( ... )
}
```

> 🚨 **MANDATORY**: `quickview` and `detailview` blocks must be generated **only inside device configurations** (`web > reports > report <link_name>`, `phone > reports > report <link_name>`, `tablet > reports > report <link_name>`). They must **NOT** be placed directly inside the report definition. Each device (web, phone, tablet) has its own quick view and detail view layout, configured separately in the respective device block. See [Device Configuration](../devices/index.md) for the full device block structure.

> 🚨 **MANDATORY — Block order**: Inside the report definition, blocks MUST appear in the exact order shown in the [DS Structure](#ds-structure) above:
> 1. View attributes (`displayName`, `template`, `print template`)
> 2. `show all rows from <form> [criteria] ( ... )` (field columns)
> 3. `filters`
> 4. `group by`
> 5. `options`
> 6. `custom actions`
> 7. `conditional formatting`
>
> Reordering blocks (e.g., placing `options` before `show all rows from`, or `custom actions` before `options`) produces an invalid DS. Omit any block that does not apply, but never change the relative order of the blocks you do emit.
>
> **Note:** `sort by` is **not supported** for calendar reports — do not emit it. Calendar entries are always ordered by their date fields.

---

## Calendar-Specific Options

| Option | Type | Possible Values | Description | Required |
|---|---|---|---|---|
| `display type` | Enum | `month`, `week`, `day` | Default calendar view mode — if omitted, `month` is used | Yes |
| `week start day` | Enum | `sunday`, `monday`, `tuesday`, `wednesday`, `thursday`, `friday`, `saturday` | First day of the week — if omitted, `sunday` is used | No |
| `display field` | FieldRef | `<field_link_name>` — any field from the base form (typically a text/name field) | Field shown on each calendar entry | Yes |
| `start date` | FieldRef | `<date_or_datetime_field_link_name>` — must be a `date` or `datetime` field | Date/DateTime field for event start | Yes |
| `end date` | FieldRef | `<date_or_datetime_field_link_name>` — must be a `date` or `datetime` field | Date/DateTime field for event end | No |
| `default date` | Block | Sub-block — see [Default Date Properties](#default-date-properties) | Default date the calendar opens to — if omitted, `day = Today`, `month = Currentmonth`, `year = Currentyear` is used | No |

### Display Type Values

| Value | Description |
|---|---|
| `month` | Monthly calendar view — shows a full month grid (default if `display type` is omitted) |
| `week` | Weekly calendar view — shows a single week |
| `day` | Daily calendar view — shows a single day |

---

### Default Date Properties

The `default date` block specifies the initial date the calendar opens to. Use either a fixed `value` **or** the relative `day`, `month`, and `year` properties.

#### Fixed Date

| Property | Type | Description |
|---|---|---|
| `value` | String | Specific date in `dd-MM-yyyy` format (quoted) |

#### Relative Date

| Property | Possible Values | Description |
|---|---|---|
| `day` | `Today`, `Yesterday`, `Tomorrow` | Relative day selection |
| `month` | `Currentmonth`, `Lastmonth`, `Nextmonth` | Relative month selection |
| `year` | `Currentyear`, `Lastyear`, `Nextyear` | Relative year selection |

> **Note**: When using relative properties, all three (`day`, `month`, `year`) must be specified together. Values are case-insensitive but the canonical form uses title-case (e.g., `Today`, `Currentmonth`).

> **Default**: If the `default date` block is omitted entirely, the calendar opens with the relative values `day = Today`, `month = Currentmonth`, `year = Currentyear`.

---

## Supported Attribute Blocks

| Block | Description | Reference | Mandatory |
|---|---|---|---|
| Field Columns | Column definitions and display properties | [field-columns.md](./field-columns.md) | Yes |
| Filters & Grouping | Quick/custom filters, grouping (sorting not supported — see note above) | [filters-sorting.md](./filters-sorting.md) | No |
| Custom Actions | Row/header actions | [custom-actions.md](./custom-actions.md) | No |
| Views & Formatting | Quick/detail view, conditional formatting | [views-formatting.md](./views-formatting.md) | No |

> **⚠️ Mandatory**: All fields referenced in `filters` (quick filters), `custom filters` (criteria expressions), `group by`, and the `options` block (including `display field`, `start date`, and `end date`) **must** exist in the field definition (`show all rows from` block). Any field used for the calendar's display, date positioning, filtering, or grouping that is not declared as a field column will result in an invalid DS.

> **⚠️ Mandatory**: The **ID** field is **not allowed** in `filters` blocks. Using the ID field for filtering will result in an invalid DS.

---

## Complete DS Example — Leave Calendar

```
calendar Leave_Calendar
{
    displayName = "Team Leave Calendar"
    show all rows from Leave_Request [Status == "Approved"]
    (
        Employee_Name
        Leave_Type
        Start_Date
        End_Date
    )
    filters
    (
        Leave_Type
        Employee_Name
    )
    options
    (
        display type = month
        week start day = monday
        display field = Employee_Name
        start date = Start_Date
        end date = End_Date
        default date
        (
            day   = Today
            month = Currentmonth
            year  = Currentyear
        )
    )
}
```

---

## Related Documents

| Document | Covers |
|---|---|
| [Reports -- DS Reference](./index.md) | Report types, attributes, critical rules |
| [Field Columns](./field-columns.md) | Column definitions, properties, aggregates |
| [Filters & Sorting](./filters-sorting.md) | Filters, grouping, and sorting |
| [Custom Actions](./custom-actions.md) | Custom actions |
| [Views & Formatting](./views-formatting.md) | Quick/detail views and conditional formatting |

