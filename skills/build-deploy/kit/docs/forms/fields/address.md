# Address Field -- Detail

> **Parent**: [fields.md](../fields.md)

The Address field is a composite that contains multiple sub-fields. ALL sub-fields MUST be included.

## Syntax

```
type = address
displayname = "<name>"
capture_coordinates = true|false
adjust_using_map = true|false
address_line_1
(
    type = address_line_1
    displayname = "<display>"
)
address_line_2
(
    type = address_line_2
    displayname = "<display>"
    visibility = false                   -- if hidden
)
district_city
(
    type = district_city
    displayname = "<display>"
    visibility = false                   -- if hidden
)
state_province
(
    type = state_province
    displayname = "<display>"
    visibility = false                   -- if hidden
)
postal_Code
(
    type = postal_Code
    displayname = "<display>"
    visibility = false                   -- if hidden
)
country
(
    type = country
    displayname = "<display>"
    visibility = false                   -- if hidden
)
latitude
(
    type = latitude
    displayname = "<display>"
    visibility = false                   -- if hidden
)
longitude
(
    type = longitude
    displayname = "<display>"
    visibility = false                   -- if hidden
)
```

> ⚠️ **MANDATORY — sub-field link names**: The link name (block identifier) of each sub-field MUST be exactly `address_line_1`, `address_line_2`, `district_city`, `state_province`, `postal_Code`, `country`, `latitude`, `longitude` — case-sensitive (note `postal_Code` has an uppercase C). Do NOT use `Address_Line_1`, `Postal_Code`, etc. The `displayname` is free-form.

Sub-fields: `address_line_1`, `address_line_2`, `district_city`, `state_province`, `postal_Code`, `country`, `latitude`, `longitude`. ALL eight must be emitted. Composite sub-fields do NOT get their own `row`/`column`.

> ⚠️ **`visibility` support**: `visibility = false` is supported on every Address sub-field **except `address_line_1`** — `address_line_1` is always visible. The other seven sub-fields may be hidden.

When referencing in lookup `displayformat`, use dot notation: `[Address.district_city]`, `[Address.country]`, etc.

## Example

```
must have Home_Address
(
    type = address
    displayname = "Home Address"
    capture_coordinates = true
    adjust_using_map = true
    address_line_1
    (
        type = address_line_1
        displayname = "Street Address"
    )
    address_line_2
    (
        type = address_line_2
        displayname = "Apartment / Suite"
    )
    district_city
    (
        type = district_city
        displayname = "City"
    )
    state_province
    (
        type = state_province
        displayname = "State"
    )
    postal_Code
    (
        type = postal_Code
        displayname = "ZIP Code"
    )
    country
    (
        type = country
        displayname = "Country"
    )
    latitude
    (
        type = latitude
        displayname = "Latitude"
        visibility = false
    )
    longitude
    (
        type = longitude
        displayname = "Longitude"
        visibility = false
    )
)
```
