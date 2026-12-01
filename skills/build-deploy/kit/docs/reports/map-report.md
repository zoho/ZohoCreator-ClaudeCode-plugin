# Map Report

> **Parent**: [Reports -- DS Reference](./index.md)  
> **Report Type**: `map`

---

## Overview

Displays records as pins on a geographic map. Records are positioned based on an address field, with optional default center coordinates and display radius. Ideal for visualizing office locations, customer addresses, delivery routes, and any geolocation-based data.

> **Note**: The map supports three view modes at runtime — **Basic** (default), **Satellite**, and **Street**. No corresponding DS option for this is documented/verified here; treat this as informational product behavior rather than a generation-time setting.

### Report Type Constraints

| Report Type | Base Field Requirement |
|---|---|
| Map | Based-on field must be an `address` field |

> **Constraint**: The `display field` must be an **address** type field.

---

## DS Structure

```
map <report_link_name>
{
    displayName = "<display_name>"
    template = <template_link_name>                ← if custom template assigned
    print template = <print_template_link_name>    ← if print template assigned

    show all rows from <form_link_name> [<criteria>]
    (
        <field column definitions>
    )

    filters ( ... )

    options
    (
        display field = <address_field_link_name>
        location
        (
            latitude = <latitude_value>
            longitude = <longitude_value>
        )
        radius = <radius_value> Kms|Miles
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
> 4. `options`
> 5. `custom actions`
> 6. `conditional formatting`
> 7. `customlayouts`
>
> Map does NOT support `group by` or `sort by`. Reordering blocks (e.g., placing `options` before `show all rows from`, or `custom actions` before `options`) produces an invalid DS. Omit any block that does not apply, but never change the relative order of the blocks you do emit.

---

## Map-Specific Options

| Option | Type | Possible Values | Description | Required |
|---|---|---|---|---|
| `display field` | FieldRef | `<address_field_link_name>` | Address field for pin placement. Must reference a field of type **address** | Yes |
| `location` | Block | — | Block containing `latitude` and `longitude` for the default map center | No |
| `latitude` | Number | `-90.0` to `90.0` (decimal degrees) | Center latitude. Positive = North, Negative = South | With `location` |
| `longitude` | Number | `-180.0` to `180.0` (decimal degrees) | Center longitude. Positive = East, Negative = West | With `location` |
| `radius` | Number + Unit | `<positive_number> Kms`, `<positive_number> Miles` | Display radius around the center. Unit must be `Kms` or `Miles` | No |

### Radius Unit Values

| Value | Description |
|---|---|
| `Kms` | Radius measured in kilometers |
| `Miles` | Radius measured in miles |

---

## Supported Attribute Blocks

| Block | Description | Reference | Mandatory |
|---|---|---|---|
| Field Columns | Column definitions and display properties | [field-columns.md](./field-columns.md) | Yes |
| Filters & Sorting | Quick/custom filters | [filters-sorting.md](./filters-sorting.md) | No |
| Custom Actions | Row/header actions | [custom-actions.md](./custom-actions.md) | No |
| Views & Formatting | Quick/detail view, conditional formatting | [views-formatting.md](./views-formatting.md) | No |
| Custom Layouts | Templates and custom HTML layouts | [custom-layouts.md](./custom-layouts.md) | No |

> **Note**: Map reports do **not** support `group by` or `sort by`.

> **⚠️ Mandatory**: All fields referenced in `filters` (quick filters), `custom filters` (criteria expressions), and the `options` block (the `display field` — the address field used for pin placement) **must** exist in the field definition (`show all rows from` block). Any field used for the map's pin placement or filtering that is not declared as a field column will result in an invalid DS.

> **⚠️ Mandatory**: The **ID** field is **not allowed** in `filters` blocks. Using the ID field in filtering will result in an invalid DS.

---

## Complete DS Example — Office Locations

```
map Office_Locations
{
    displayName = "Office Locations"
    show all rows from Offices [Status == "Active"]
    (
        Office_Name
        Office_Address
        Contact_Person
        Phone
    )
    filters
    (
        Region
        Office_Type
    )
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
    conditional formatting
    (
        "Missing Contact"
        {
            condition = (Contact_Person is null)
            format = "color:#8b0808;map-icon:location-gps;map-icon-color:#ffffff;"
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
| [Filters & Sorting](./filters-sorting.md) | Filters |
| [Custom Actions](./custom-actions.md) | Custom actions |
| [Custom Layouts](./custom-layouts.md) | Templates and custom HTML layouts |
| [Views & Formatting](./views-formatting.md) | Quick/detail views and conditional formatting |

