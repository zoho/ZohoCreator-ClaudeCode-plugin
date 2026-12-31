# Views & Formatting

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Applies To**: Quick View & Detail View — All report types; Conditional Formatting — List, Spreadsheet, Calendar, Kanban, Map (Map is pin-styling only, no `fields`)

---

## Overview

**Quick view** provides a compact record preview (hover/click), while **detail view** shows the full record with multiple sections. **Conditional formatting** applies visual formatting to records/fields based on criteria rules.

> 🚨 **MANDATORY**: `quickview` and `detailview` blocks must be generated **only inside device configurations** (`web > reports > report <link_name>`, `phone > reports > report <link_name>`, `tablet > reports > report <link_name>`). They must **NOT** be placed directly inside the report definition itself. Each device (web, phone, tablet) has its own quick view and detail view layout, configured separately in the respective device block. See [Device Configuration](../devices/index.md) for the full device block structure.

---

## 1. Quick View

Defines the preview layout shown when hovering over or clicking a record row.

### DS Structure

```
quickview
(
    layout
    (
        type = <layout_type>

        <data_block_identifier>
        (
            layout type = <type>
            fields
            (
                <field_link_name>
                <field_link_name> as "<display_label>"
                <lookup_field>.<sub_field> as "<label>"
                <SubFormLinkName>.<FirstSubFormFieldLinkName> as "<SubFormDisplayName>"    ← sub-form (see note below)
            )
        )
    )
    menu
    (
        header
        (
            Edit
            Duplicate
            Delete
            Print
            Add
            Import
            Export
        )
        record
        (
            Edit
            Duplicate
            Delete
            Print
        )
    )
    action
    (
        on click
        (
            View Record
        )
        on right click
        (
            Edit
            Delete
            Duplicate
            View Record
            Print
        )
    )
)
```

> 🚨 **MANDATORY — sub-forms in quick view**: a sub-form appears as exactly ONE entry in `fields`:
>
> ```
> <SubFormLinkName>.<SubFormFieldLinkName> as "<SubFormDisplayName>"
> ```
>
> `<SubFormFieldLinkName>` is always the **first field of the sub-form** (in its definition order), and the label is the sub-form field's `displayname`. This holds **irrespective of which display fields the report definition shows** (for example a `field = A + " " + B` column in the report). Do NOT use the `field = ... + ...` delimiter form here, and do NOT list further sub-fields of the same sub-form.

---

## 2. Detail View

Defines the full record detail layout when opening a record.

### DS Structure

```
detailview
(
    layout
    (
        type = <layout_type>

        datablock1
        (
            layout type = <type>
            title = "<section_title>"
            fields
            (
                <field_link_name>
                <field_link_name> as "<display_label>"
                "<button_field_name>"                    ← action buttons
            )
        )
        datablock2
        (
            layout type = <type>
            title = "<section_title>"
            related field = <lookup_field_link_name>     ← related form data (see note below)
            fields
            (
                <field_link_name> as "<label>"
                <SubFormLinkName>.<FirstSubFormFieldLinkName> as "<SubFormDisplayName>"    ← sub-form (see note below)
            )
        )
    )
    menu
    (
        header
        (
            Edit
            Duplicate
            Delete
            Print
        )
    )
)
```

> 🚨 **MANDATORY — sub-forms in detail view**: a sub-form appears as exactly ONE entry in `fields`:
>
> ```
> <SubFormLinkName>.<SubFormFieldLinkName> as "<SubFormDisplayName>"
> ```
>
> `<SubFormFieldLinkName>` is always the **first field of the sub-form** (in its definition order), and the label is the sub-form field's `displayname`. This holds **irrespective of which display fields the report definition shows** (for example a `field = A + " " + B` column in the report). Do NOT use the `field = ... + ...` delimiter form here, and do NOT list further sub-fields of the same sub-form.

> 🚨 **MANDATORY — `related field`**: The field specified in `related field` **must** exist in the form of the current report, and that field **must** be of type **lookup** or **subform**. Using any other field type or a field not present in the report's form will result in an error.
>
> **When `related field` is a sub-form**: the block's `fields` holds exactly ONE entry, `<SubFormLinkName>.<FirstSubFormFieldLinkName> as "<SubFormDisplayName>"` (the sub-form's first field, labelled with the sub-form's `displayname`), following the sub-form rule above. Do not list further sub-fields in that block.

---

## Layout Types

### Top-Level `type` Values (Quick View / Detail View)

The `type` property in the top-level `layout` block accepts numeric values:

| Value | Description |
|---|---|
| `1` | Standard layout (most common) |
| `2` | Alternate layout |

### Data Block `layout type` Values

The `layout type` property inside data blocks (`datablock1`, `datablock2`, etc.) uses these values:

| Value | Description | Typical Usage |
|---|---|---|
| `-1` | Compact fields layout | Quick view data blocks |
| `-2` | Sectioned fields layout with title | Detail view data blocks |

### Layout Source Types (Canvas/Custom)

| Property | Possible Values | Description |
|---|---|---|
| `source` | `"<template_name>"` — name of a canvas/custom template | Template source for canvas layouts |
| `selectedlayout` | `"<layout_name>"` — name of a specific layout within the template | Selected layout variant |


---

## Action Contexts

| Context | Platform | Trigger |
|---|---|---|
| `on click` | Web | Left click on record |
| `on right click` | Web | Right click on record |
| `on tap` | Mobile | Tap on record |
| `on long press` | Mobile | Long press on record |
| `on left swipe` | Mobile | Left swipe on record |
| `on right swipe` | Mobile | Right swipe on record |

### Available Menu / Action Items

The following built-in actions can be used inside `menu > header`, `menu > record`, and `action` blocks:

| Action Name | Description | Available In |
|---|---|---|
| `Add` | Add a new record | `menu > header` |
| `Edit` | Edit the record | `menu > header`, `menu > record`, `action` |
| `Delete` | Delete the record | `menu > header`, `menu > record`, `action` |
| `Duplicate` | Duplicate the record | `menu > header`, `menu > record`, `action` |
| `Print` | Print the record | `menu > header`, `menu > record`, `action` |
| `Import` | Import records | `menu > header` |
| `Export` | Export records | `menu > header` |
| `View Record` | Open full record view | `action` |
| `"<custom_action_name>"` | Any custom action defined in the report | `menu > header`, `menu > record`, `action` |

---

## Quick View vs Detail View

| Feature | Quick View | Detail View |
|---|---|---|
| **Purpose** | Record preview/hover | Full record detail |
| **`action` block** | Yes (`on click`, `on right click`) | No |
| **`menu > record`** | Yes | No |
| **Multiple data blocks** | Typically one | Can have multiple with titles |
| **`title` on data blocks** | No | Yes |
| **`related field`** | No | Yes (for showing related form data) |
| **Button fields** | No | Yes (quoted strings) |
| **Typical `layout type`** | `-1` | `1` |
| **Typical datablock `layout type`** | `-1` | `-2` |

---

## Device-Specific View Configurations

Reports support separate quick view and detail view configurations for different devices:

| Configuration Key | Device | View Type |
|---|---|---|
| `web_all_records_quick_view_config` | Web | Quick View |
| `web_detailed_record_view_config` | Web | Detail View |
| `all_records_config` | Phone | Quick View |
| `detailed_record_view_phone_config` | Phone | Detail View |
| `all_records_tablet_config` | Tablet | Quick View |
| `detail_view_tablet_config` | Tablet | Detail View |

---

## Quick View Example

```
quickview
(
    layout
    (
        type = 1
        datablock1
        (
            layout type = -1
            fields
            (
                Employee_Name as "Name"
                Email
                Department
                Phone
            )
        )
    )
    menu
    (
        header
        (
            Add
            Edit
            Delete
            Export
        )
        record
        (
            Edit
            Delete
            Duplicate
        )
    )
    action
    (
        on click
        (
            View Record
        )
        on right click
        (
            Edit
            Delete
            Duplicate
            View Record
            Print
        )
    )
)
```

---

## Detail View Example

```
detailview
(
    layout
    (
        type = 1
        datablock1
        (
            layout type = -2
            title = "Personal Information"
            fields
            (
                Employee_Name as "Full Name"
                Email as "Email Address"
                Phone as "Contact Number"
                Date_of_Birth as "Date of Birth"
            )
        )
        datablock2
        (
            layout type = -2
            title = "Employment Details"
            fields
            (
                Department
                Designation
                Join_Date as "Date of Joining"
                Salary as "Annual Salary"
            )
        )
    )
    menu
    (
        header
        (
            Edit
            Duplicate
            Delete
            Print
        )
    )
)
```

---

## 3. Conditional Formatting

Applies visual formatting to records/fields based on criteria. Rules are evaluated per record, and matching records have the specified CSS-like formatting applied to the designated fields.

### DS Structure

```
conditional formatting
(
    "<rule_name>"
    {
        condition = (<criteria_expression>)
        fields = [<field1>, <field2>, ...]
        format = "<formatting_options>"
    }
)
```

### Properties

| Property | Type | Possible Values | Description |
|---|---|---|---|
| `condition` | Criteria | `(<criteria_expression>)` — supports `==`, `!=`, `>`, `<`, `>=`, `<=`, `.contains()`, `&&`, `||`, `is null`, `is not null`, date operators (`is today`, `in last n days`, etc.) | Boolean expression determining when formatting applies |
| `fields` | Array | `[<field_link_name_1>, <field_link_name_2>, ...]` — list of field link names from the base form | List of field link names to apply formatting to — **not used for Map** (map pins have no field columns to target; `format` alone determines pin appearance) |
| `format` | String | CSS-like property string — see Supported Format Properties below | Visual formatting specification |

### Supported Format Properties

The `format` string uses CSS-like syntax with semicolon-separated property pairs. Common properties include:

| CSS Property | Possible Values | Description | Example |
|---|---|---|---|
| `background-color` | Any valid CSS color — hex (`#FFE0E0`), named (`red`, `yellow`), rgb (`rgb(255,0,0)`) | Cell/row background color | `"background-color:#FFE0E0"` |
| `color` | Any valid CSS color — hex (`#CC0000`), named (`red`), rgb | Text color | `"color:#CC0000"` |
| `font-weight` | `bold`, `normal`, `100`–`900` | Text weight | `"font-weight:bold"` |
| `font-style` | `italic`, `normal`, `oblique` | Text style | `"font-style:italic"` |
| `border-left` | `<width> <style> <color>` — e.g., `4px solid #FF0000` | Left border indicator | `"border-left:4px solid #FF0000"` |
| `border-right` | `<width> <style> <color>` | Right border indicator | `"border-right:4px solid #00FF00"` |
| `border-top` | `<width> <style> <color>` | Top border indicator | `"border-top:2px solid #0000FF"` |
| `border-bottom` | `<width> <style> <color>` | Bottom border indicator | `"border-bottom:2px dashed #999999"` |
| `text-decoration` | `underline`, `line-through`, `none`, `overline` | Text decoration | `"text-decoration:underline"` |
| `map-icon` | Icon identifier (e.g., `location-gps`, `food-barbecue-02`) — see [icons/index](../icons/index.md) | Pin icon — **Map only** | `"map-icon:location-gps"` |
| `map-icon-color` | Any valid CSS color — hex, named, rgb | Pin icon color — **Map only** | `"map-icon-color:#ffffff"` |

> **Combining properties**: Use semicolons to combine — e.g., `"background-color:#FFE0E0;color:#CC0000;font-weight:bold"`. For Map, combine `color` (pin color) with `map-icon`/`map-icon-color` — e.g., `"color:#8b0808;map-icon:location-gps;map-icon-color:#ffffff;"`

### Conditional Formatting Applicability

| Report Type | Conditional Formatting |
|---|---|
| List / Spreadsheet | ✅ Yes |
| Calendar | ✅ Yes |
| Kanban | ✅ Yes |
| Timeline | ❌ No |
| Map | ✅ Yes — pin `color`/`map-icon`/`map-icon-color` only, no `fields` |

### Conditional Formatting Examples

#### Highlight Overdue Records
```
conditional formatting
(
    "Highlight Overdue"
    {
        condition = (Due_Date < zoho.currentdate && Status != "Completed")
        fields = [Task_Name, Due_Date, Status]
        format = "background-color:#FFE0E0;color:#CC0000"
    }
)
```

#### Multiple Formatting Rules
```
conditional formatting
(
    "Highlight Overdue"
    {
        condition = (Due_Date < zoho.currentdate && Status != "Completed")
        fields = [Task_Name, Due_Date, Status]
        format = "background-color:#FFE0E0;color:#CC0000"
    }
    "Mark Completed"
    {
        condition = (Status == "Completed")
        fields = [Task_Name, Status]
        format = "background-color:#E0FFE0;color:#006600"
    }
    "High Priority"
    {
        condition = (Priority == "High")
        fields = [Task_Name, Priority]
        format = "border-left:4px solid #FF0000;font-weight:bold"
    }
)
```

---

## Related Documents

| Document | Covers |
|---|---|
| [Reports -- DS Reference](./index.md) | Report types, attributes, critical rules |
| [Field Columns](./field-columns.md) | Fields displayed in views and referenced in formatting |
| [Custom Actions](./custom-actions.md) | Actions available in menus |
| [Filters & Sorting](./filters-sorting.md) | Criteria syntax (shared with filters) |
