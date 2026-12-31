# Field Columns

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Applies To**: All report types

---

## Overview

Field columns define which fields appear in the report and how they are displayed. They are rendered inside the parenthesized block after `show all rows from`.

---

## Critical Rules

1. **Encrypted fields MUST have `encryption format`**: If a field has `isencrypted = true` in the form, its report column MUST always include the `encryption format` property. It is never optional.
2. **`show value on click` only for masked formats**: Only emit `show value on click` when `encryption format` is `hide all`, `show first <n> characters`, or `show last <n> characters`. Never emit it with `show all`.
3. **n ≤ 100**: When using `show first <n> characters` or `show last <n> characters`, `n` must not exceed 100.
4. **`encryption format` before `show value on click`**: Always write `encryption format` first, then `show value on click` below it.

---

## Basic Column Syntax

```
(
    <field_link_name>                                ← simple field
    <field_link_name> as "<display_label>"           ← field with custom label
    <lookup_field>.<sub_field>                       ← lookup sub-field
    <lookup_field>.<sub_field> as "<label>"           ← lookup sub-field with label
    <subform_field>.<sub_field> as "<label>"         ← subform, ONE sub-field shown
    <subform_field>                                  ← subform, SEVERAL sub-fields shown (needs `field =`)
)
```

### Subform columns

A subform is shown in a report in one of two ways, decided by how many of its sub-fields the report should display. The column goes in the report `.ds` only. Names in `<>` are component link names, not keywords. This applies to inline subforms and to subforms that reference another form (`values = Form.ID`).

**One sub-field: list it directly.**

```
<SubFormLinkName>.<SubFormFieldLinkName> as "<SubFormName>"
```

To make it a clickable link to the record, add `isLinkEnabled = true`:

```
<SubFormLinkName>.<SubFormFieldLinkName> as "<SubFormName>"
(
    isLinkEnabled = true
)
```

**Two or more sub-fields: ONE column for the whole subform, with `field =`.** The column is named by the subform field's link name alone. The sub-fields are joined with `+`, and the string literal between two of them is the delimiter shown between their values: a space `" "`, a comma `", "`, a pipe `" | "`, or any custom text.

```
<SubFormLinkName>
(
    field = <SubFormLinkName>.<SubFormFieldLinkName> + "<delimiter>" + <SubFormLinkName>.<SubFormFieldLinkName>
)
```

Example (a `Students` subform with `Student_Email` and `Student_Phone`):

```
Students
(
    field = Students.Student_Email + " | " + Students.Student_Phone
)
```

> **Never list several sub-fields of the same subform as separate dotted columns.** This is wrong:
>
> ```
> Students.Student_Email as "Email"
> Students.Student_Phone as "Phone"
> ```
>
> Use the `field =` form above instead. The dotted single-column form is only for a subform where just one sub-field is shown.

Subform columns are valid in columns only, **not** in filters (see [filters-sorting.md](filters-sorting.md)).

> **Quick view and detail view differ.** The rules above are for the report definition's columns. In `quickview` and `detailview`, a sub-form is always ONE entry `<SubFormLinkName>.<FirstSubFormFieldLinkName> as "<SubFormDisplayName>"` using the sub-form's first field, whatever display fields the report defines. See [views-formatting.md](views-formatting.md).

---

## Column with Properties

```
<field_link_name>
(
    display = total, average, min, max               ← aggregate functions (numeric)
    islinkenabled = true | false                     ← link to record (Lookup, Subform, Lookup Reference, Subform Reference)
    view = <view_link_name>                          ← reference view (sub-forms)
    field = <SubForm.F1> + " " + <SubForm.F2>        ← display fields (sub-forms), joined with + and a delimiter string
    select = "<custom_decision>"                     ← row select action
    unselect = "<custom_decision>"                   ← row unselect action
    encryption format = show all | hide all | show first <n> characters | show last <n> characters
    show value on click = enable | disable           ← encrypted field reveal (all formats except show all)
    displayformat = <format>                         ← date/phone/rich text format
    delimiter = newline | comma                      ← multi-select separator
    foldcontent = enable | disable                   ← text area truncation
    linktodial = enable | disable                    ← phone click-to-call
    displaytrue = "<text>"                           ← checkbox true label
    displayfalse = "<text>"                          ← checkbox false label
    dimension = thumbnail | actualsize | <value>     ← image/barcode size
    imagewidth = <value>                             ← image width (custom)
    imageheight = <value>                            ← image height (custom)
)
```

---

## Column Properties Reference

| Property | Type | Possible Values | Description | Applicable To |
|---|---|---|---|---|
| `display` | Enum List | `total`, `average`, `min`, `max` (comma-separated combination) | Aggregate functions displayed below the column | Number, Decimal, Currency, Percentage |
| `islinkenabled` | Boolean | `true`, `false` | Enable click-to-open record link | Lookup, Subform, Lookup Reference, Subform Reference fields |
| `view` | LinkName | `<view_link_name>` — link name of a sub-form report/view | Reference view for sub-form fields | Sub-form fields |
| `field` | MergeFields | `<SubFormLinkName>.<field1> + "<delimiter>" + <SubFormLinkName>.<field2> + ...` — subform field link names joined with `+`; the delimiter is a string literal (space, comma, or any custom text) | Fields shown together in the subform column | Sub-form column (`<SubFormLinkName>`) when showing two or more sub-fields |
| `select` | String | `"<custom_decision_name>"` — name of a custom decision/action | Action triggered when row is selected | All fields |
| `unselect` | String | `"<custom_decision_name>"` — name of a custom decision/action | Action triggered when row is unselected | All fields |
| `encryption format` | Enum | `show all`, `hide all`, `show first <n> characters`, `show last <n> characters` — see [Encryption Format Values](#encryption-format-values) | Encrypted field display type; must be set before `show value on click` | Encrypted fields |
| `show value on click` | Enum | `enable`, `disable` | Allow user to reveal encrypted value on click; applicable for all formats **except** `show all` | Encrypted fields |
| `displayformat` | Enum | Values depend on field type — see [Display Format Values](#display-format-values) | Display format | Date, DateTime, Phone, Rich Text, Name, Address, Location |
| `delimiter` | Enum | `newline` (default), `comma` | Multi-select separator | Multi-select fields |
| `foldcontent` | Enum | `enable`, `disable` | Truncation toggle for long content | Text Area, Multi Line, Rich Text |
| `linktodial` | Enum | `enable`, `disable` | Enable phone dialing on click | Phone fields |
| `displaytrue` | String | Any custom string (e.g., `"Active"`, `"Yes"`, `"Enabled"`) | Custom label for checked state | Checkbox fields |
| `displayfalse` | String | Any custom string (e.g., `"Inactive"`, `"No"`, `"Disabled"`) | Custom label for unchecked state | Checkbox fields |
| `dimension` | Enum / Size | `thumbnail` (default), `actualsize`, or a custom numeric value | Image/barcode display size | Image, Barcode/QR |
| `imagewidth` | Size | Positive integer in px (e.g., `100`, `200`, `400`) | Custom image width — used when `dimension` is custom | Image fields |
| `imageheight` | Size | Positive integer in px (e.g., `50`, `100`, `200`) | Custom image height — used when `dimension` is custom | Image fields |

---

## Aggregate Functions

Available in column `display` property for numeric fields:

| Function | Description |
|---|---|
| `total` | Sum of all values in the column |
| `average` | Average of all values |
| `min` | Minimum value |
| `max` | Maximum value |

---

## Display Format Values

The `displayformat` property accepts different values depending on the field type:

### Date / DateTime Fields

| Value | Description |
|---|---|
| `fulldate` | Full date representation (default) |
| `dayofmonth` | Day of the month only |
| `month` | Month only |
| `year` | Year only |
| `weekday` | Day of the week |
| `monthandyear` | Month and year |
| `dateonly` | Date portion only (DateTime fields) |
| `timeonly` | Time portion only (DateTime fields) |

### Phone Fields

| Value | Description |
|---|---|
| `plainnumber` | Raw unformatted number (default) |
| `formattednumber` | Country-code spaced number |

> ⚠️ **MANDATORY co-existence (Phone fields)**: `linktodial` and `displayformat` must always be emitted together. If one is present, the other MUST also be present. Never emit `linktodial` without `displayformat`, and never emit `displayformat` (on a phone field) without `linktodial`.

### Rich Text Fields

| Value | Description |
|---|---|
| `html` | Render as HTML (default) |
| `plaintext` | Strip HTML, display as plain text |

### Name Fields (Composite)

| Value | Description |
|---|---|
| `FirstName_LastName` | First name followed by last name (default) |
| `LastName_FirstName` | Last name, first name |

### Address Fields (Composite)

| Value | Description |
|---|---|
| `Show_As_Text` | Display as text address (default) |
| `Static_Map_plot` | Display as static map plot |
| `Link_to_Map` | Display as a link to map |

### Location Fields

| Value | Description |
|---|---|
| `Show_As_Text` | Display as address text (default) |
| `Show_As_Decimal_Coordinates` | Display as decimal coordinates |
| `Show_As_DMS_Coordinates` | Display as DMS (degrees/minutes/seconds) coordinates |

---

## Encryption Format Values

The `encryption format` property controls how encrypted field values are displayed in the report column. Always set this **before** `show value on click`.

| Value | Description | `show value on click` available |
|---|---|---|
| `show all` | Shows the full decrypted value (no masking) | No |
| `hide all` | Masks the entire value | Yes |
| `show first <n> characters` | Shows the first *n* characters, masks the rest. **n must be ≤ 100** | Yes |
| `show last <n> characters` | Shows the last *n* characters, masks the rest. **n must be ≤ 100** | Yes |

> `show value on click` is only applicable when `encryption format` is `hide all`, `show first <n> characters`, or `show last <n> characters`. Never emit it with `show all`.

---

## Delimiter Values

| Value | Description |
|---|---|
| `newline` | Each choice on a separate line (default) |
| `comma` | Choices separated by commas |

---

## Fold Content (Truncation) Values

| Value | Description |
|---|---|
| `enable` | Truncate long content with a "show more" fold |
| `disable` | Display full content without truncation |

---

## Image / Barcode Dimension Values

| Value | Description |
|---|---|
| `thumbnail` | Small thumbnail preview (default) |
| `actualsize` | Actual image size |
| *(custom)* | Set `imagewidth` and `imageheight` in px for a custom size |

---

## Examples

### Simple Columns
```
(
    Employee_Name
    Email
    Department
    Join_Date
)
```

### Columns with Labels
```
(
    Employee_Name as "Full Name"
    Email as "Email Address"
    Department.Name as "Department Name"
)
```

### Columns with Properties
```
(
    Employee_Name as "Full Name"
    (
        islinkenabled = true
    )
    Email
    (
        encryption format = show first 3 characters
        show value on click = enable
    )
    Salary
    (
        display = total, average
    )
    Phone
    (
        displayformat = formattednumber
        linktodial = enable
    )
    Join_Date
    (
        displayformat = monthandyear
    )
    Is_Active
    (
        displaytrue = "Active"
        displayfalse = "Inactive"
    )
    Notes
    (
        displayformat = plaintext
        foldcontent = enable
    )
    Skills
    (
        delimiter = comma
    )
    Profile_Photo
    (
        dimension = thumbnail
    )
    Banner_Image
    (
        imagewidth = 200
        imageheight = 100
    )
)
```

---

## Related Documents

| Document | Covers |
|---|---|
| [Reports -- DS Reference](./index.md) | Report types, attributes, critical rules |
| [List / Spreadsheet Report](./list-report.md) | List report with full column example |
| [Filters & Sorting](./filters-sorting.md) | Filtering and sorting by column fields |
| [Custom Actions](./custom-actions.md) | Inline custom actions within columns |
