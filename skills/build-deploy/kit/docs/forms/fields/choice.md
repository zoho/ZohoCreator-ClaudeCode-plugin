# Choice Fields -- Detail

> **Parent**: [fields.md](../fields.md)

Non-lookup choice fields with static values.

## Syntax

```
<Field_Label>
(
    type = picklist|radiobuttons|list|checkboxes
    displayname = "<name>"
    values = {"val1", "val2", "val3"}
    initial value = "<default>"
    sortorder = ascending                    -- if sorted
    others option = true                     -- picklist & radiobuttons ONLY. Enables free-text "Others" choice.
    layout = <int>                           -- radiobuttons & checkboxes ONLY. Values: 1, 2, or 3 (number of columns to lay out the values)
    maxchar = <int>                          -- inline single select only
)
```

## Type Mapping

| Use case | Type |
|---|---|
| Single-select dropdown | `picklist` |
| Single-select radio buttons | `radiobuttons` |
| Multi-select list | `list` |
| Multi-select checkboxes | `checkboxes` |

For **lookup** choice fields (referencing another form), see [lookup.md](lookup.md).

> ⚠️ **`layout` is supported only on `radiobuttons` and `checkboxes`** — it controls the number of columns used to render the values. Valid values: `1`, `2`, or `3`. Do NOT emit `layout` on `picklist` or `list`.

> ⚠️ **`others option` is supported only on `picklist` and `radiobuttons`** — it adds a free-text "Others" choice. Do NOT emit `others option` on `list` or `checkboxes`.

## Example

```
Status
(
    type = picklist
    displayname = "Status"
    values = {"Active", "Inactive", "Pending"}
    initial value = "Pending"
)

Priority
(
    type = radiobuttons
    displayname = "Priority"
    values = {"Low", "Medium", "High", "Critical"}
    initial value = "Medium"
)

Tags
(
    type = checkboxes
    displayname = "Tags"
    values = {"Urgent", "Follow-up", "Archive", "Review"}
)
```
