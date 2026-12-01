# Name Field -- Detail

> **Parent**: [fields.md](../fields.md)

The Name field is a composite that contains multiple sub-fields. ALL sub-fields MUST be included.

## Syntax

```
type = name
displayname = "<name>"
prefix
(
    type = prefix
    displayname = "<display>"
    visibility = false                   -- if hidden
    value = {"Mr.", "Mrs.", "Ms.", "Dr."}
)
first_name
(
    type = first_name
    displayname = "<display>"
)
last_name
(
    type = last_name
    displayname = "<display>"
    visibility = false                   -- if hidden
)
suffix
(
    type = suffix
    displayname = "<display>"
    visibility = false                   -- if hidden
)
```

> ⚠️ **MANDATORY — sub-field link names**: The link name (block identifier) of each sub-field MUST be exactly `prefix`, `first_name`, `last_name`, `suffix` — lowercase, snake_case. Do NOT use `Prefix`, `First_Name`, etc. The `displayname` is free-form.

Sub-fields: `prefix`, `first_name`, `last_name`, `suffix`. ALL four must be emitted. Composite sub-fields do NOT get their own `row`/`column`.

> ⚠️ **`visibility` support**: `visibility = false` is supported on `prefix`, `last_name`, and `suffix` to hide them in the UI. It is **NOT supported on `first_name`** — `first_name` is always visible.

When referencing in lookup `displayformat`, use dot notation: `[Name.first_name]`, `[Name.last_name]`, etc.

## Example

```
must have Employee_Name
(
    type = name
    displayname = "Employee Name"
    prefix
    (
        type = prefix
        displayname = "Title"
        value = {"Mr.", "Mrs.", "Ms.", "Dr."}
    )
    first_name
    (
        type = first_name
        displayname = "First Name"
    )
    last_name
    (
        type = last_name
        displayname = "Last Name"
    )
    suffix
    (
        type = suffix
        displayname = "Suffix"
        visibility = false
    )
    row = 1
    column = 1
    width = medium
)
```
