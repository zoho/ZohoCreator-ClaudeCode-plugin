# Reports -- DS Reference

> Entry point for all report types. Includes inline syntax for each type so you can generate reports without reading detail pages.

## Report Structure
A report file contains just the `<type> <report_link_name> { ... }` block for that single report/view.

```
<type> <report_link_name>
{
    displayName = "<Display Name>"
    show all rows from <form_link_name> [<criteria>]
    (
        <field columns>
    )
    filters ( ... )
    group by ( ... )                       -- list, calendar only (not spreadsheet)
    sort by ( ... )                        -- all except map, calendar
    options ( ... )                        -- type-specific options
    custom actions ( ... )
    conditional formatting ( ... )         -- list, spreadsheet, calendar, kanban, map only (not timeline)
}
```

- Reports use `displayName` (camelCase), NOT `displayname` (lowercase).
- Only `list` and `spreadsheet` support the `default` prefix modifier. One default per form.
- The default report of a form is named `All_<Plural form name>` with `displayName = "All <Plural form name>"` (form `Patient` → `All_Patients`, "All Patients"), never only the plural (`Patients`).
- `quickview` and `detailview` go in device config (web/phone/tablet), NOT in the report definition.

---

## Report Types -- Choose the Right One

Do NOT default to `list` for everything. Pick the type that fits the data:

| Type | DS Keyword | When to use | Required field |
|---|---|---|---|
| List | `list` | General tabular browsing, master data | None |
| Spreadsheet | `spreadsheet` | Inline editing needed | None |
| Calendar | `calendar` | Date-based events, schedules, leaves | `date` or `datetime` field |
| Timeline | `timeline` | Chronological sequences, project schedules | `datetime` field (not just `date`) |
| Kanban | `kanban` | Status/stage tracking, workflows with blueprint | `picklist`, `radio`, or `lookup` field |
| Map | `map` | Geographic data, locations, addresses | `address` field |
| Custom Layout | `custom` | Report with a `customlayouts` block configured | None |

> **`custom` type — both directions apply**: A report with a `customlayouts` block MUST use `custom` as its type keyword. Conversely, if `custom` is the type keyword, a `customlayouts` block MUST be present.

---

## List / Spreadsheet

```
default list All_Employees
{
    displayName = "All Employees"
    show all rows from Employees
    (
        Employee_Name
        Email
        Department
        (
            display = total
        )
        Join_Date
        (
            displayformat = fulldate
        )
    )
    filters ( Department  Status )
    group by ( Department ascending )
    sort by ( Employee_Name ascending )
}
```

Options: `show approval process = true|false`

**MUST ReadDoc before writing list/spreadsheet reports**: [list-report.md](list-report.md)

---

## Calendar

Use when the form has date/datetime fields for events, schedules, or bookings.

```
calendar Leave_Calendar
{
    displayName = "Leave Calendar"
    show all rows from Leave_Requests [Status == "Approved"]
    (
        Employee_Name
        Leave_Type
        Start_Date
        End_Date
    )
    filters ( Leave_Type  Employee_Name )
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

### Calendar Options

| Option | Values | Required |
|---|---|---|
| `display type` | `month`, `week`, `day` | Yes |
| `display field` | any field (shown on calendar entry) | Yes |
| `start date` | `date` or `datetime` field | Yes |
| `end date` | `date` or `datetime` field | No |
| `week start day` | `sunday`, `monday`, ... `saturday` | No |
| `default date` | block with `value = "dd-MM-yyyy"` OR `day`/`month`/`year` relative values | No |

Default date relative values: `day` = Today/Yesterday/Tomorrow, `month` = Currentmonth/Lastmonth/Nextmonth, `year` = Currentyear/Lastyear/Nextyear.

**MUST ReadDoc before writing calendar reports**: [calendar-report.md](calendar-report.md)

---

## Kanban

Use when the form has a status/stage picklist, especially with blueprints.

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
    )
    filters ( Assigned_To  Priority )
    sort by ( Priority descending )
    options
    (
        display field = Status
        emptycolumn = "Unassigned"
        sort order = ascending
        record count = enable
    )
}
```

### Kanban Options

| Option | Values | Required |
|---|---|---|
| `display field` | `picklist`, `radio`, or `lookup` field (columns are grouped by this) | Yes |
| `emptycolumn` | label for cards with no value (e.g., `"Unassigned"`) — hidden unless set | No |
| `othercolumn` | label for cards whose choice was deleted (e.g., `"Other"`) — dropdown/radio only | No |
| `filter type` | `lookupcriteria`, `customcriteria` (lookup only), `manual` | No |
| `filter criteria` | `[<criteria>]` (when filter type = customcriteria) | Conditional |
| `sort order` | `ascending`, `descending`, `custom` | No |
| `record count` | `enable` | No |

Kanban does NOT support `group by`.

**MUST ReadDoc before writing kanban reports**: [kanban-report.md](kanban-report.md)

---

## Timeline

Use when the form has datetime fields for chronological visualization.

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
    sort by ( Start_DateTime ascending )
    options
    (
        display field = Project_Name
        start date = Start_DateTime
        end date = End_DateTime
    )
}
```

### Timeline Options

| Option | Values | Required |
|---|---|---|
| `display field` | any field (shown as entry title) | Yes |
| `start date` | `datetime` field (NOT just `date`) | Yes |
| `end date` | `datetime` field | No |

Timeline does NOT support `group by` or `conditional formatting`.

**MUST ReadDoc before writing timeline reports**: [timeline-report.md](timeline-report.md)

---

## Map

Use when the form has address fields for geographic visualization.

```
map Office_Locations
{
    displayName = "Office Locations"
    show all rows from Offices [Status == "Active"]
    (
        Office_Name
        Office_Address
        Contact_Person
    )
    filters ( Region  Office_Type )
    options
    (
        display field = Office_Address
        location
        (
            latitude = 37.7749
            longitude = -122.4194
        )
        radius = 50 Kms
    )
}
```

### Map Options

| Option | Values | Required |
|---|---|---|
| `display field` | `address` field (pins placed by this) | Yes |
| `location` | block with `latitude` and `longitude` (default center) | No |
| `radius` | `<number> Kms` or `<number> Miles` | No |

Map does NOT support `group by` or `sort by`. Conditional formatting is supported but pin-styling only (`color`/`map-icon`/`map-icon-color`, no `fields`).

**MUST ReadDoc before writing map reports**: [map-report.md](map-report.md)

---

## Field Columns

Inside `show all rows from ... ( )`:

```
Field_Name as "Display Label"
(
    islinkenabled = true                   -- clickable link to record
    displayformat = fulldate          -- date display format | phone format
    display = total|average|min|max        -- aggregate footer
    encryption format = show first 3 characters
    linktodial = enable                    -- phone fields
)
```

A lookup's sub-field is a dotted column:

```
Customer.Name as "Customer"
```

A subform shows **one** sub-field as a direct dotted column, and **two or more** as a single column with `field =` (joined with `+` and a delimiter string: space, comma, `" | "`, any text). Never list several sub-fields of the same subform as separate dotted columns. Report `.ds` only:

```
Students.Student_Email as "Students"      -- one sub-field (add isLinkEnabled = true for a link)

Students                                  -- several sub-fields
(
    field = Students.Student_Email + " | " + Students.Student_Phone
)
```

Not allowed in filters.

In `quickview` / `detailview` (device config) a sub-form is always ONE entry `<SubFormLinkName>.<FirstSubFormFieldLinkName> as "<SubFormDisplayName>"` — its first field, regardless of the report's display fields. See [views-formatting.md](views-formatting.md).

**MUST ReadDoc for full field column syntax**: [field-columns.md](field-columns.md)

---

## Filters and Sorting

```
filters
(
    Department                             -- quick filter dropdown
    Status
    "Active Only" : (Status == "Active")   -- named custom filter
)

group by
(
    properties ( display record count = true )
    Department ascending
)

sort by
(
    Join_Date descending
    Employee_Name ascending
)
```

- All fields in filters/group by/sort by MUST exist in the field columns.
- ID field is NOT allowed in sort by or filters.
- Lookup and subform dot-notation (`Field.SubField`) is NOT supported in filters.

**MUST ReadDoc for full filter/sort syntax**: [filters-sorting.md](filters-sorting.md)

---

## Custom Actions

**MUST ReadDoc before adding custom actions**: [custom-actions.md](custom-actions.md)

## Views and Formatting

**MUST ReadDoc for views/formatting syntax**: [views-formatting.md](views-formatting.md)

## Custom Layouts

**MUST ReadDoc for custom layout syntax**: [custom-layouts.md](custom-layouts.md)

