# Formula and Auto Number Fields -- Detail

> **Parent**: [fields.md](../fields.md)

## Formula Field

Computed fields that evaluate a Deluge expression.

```
<Field_Label>
(
    type = formula
    displayname = "<name>"
    value = <formula_expression>
    visibility = true|false
)
```

| Property | Description |
|---|---|
| `value` | The Deluge formula/script expression |
| `visibility` | Whether the computed result is shown to users |

### Example

```
Full_Name
(
    type = formula
    displayname = "Full Name"
    value = First_Name + " " + Last_Name
    visibility = true
)

Total_Cost
(
    type = formula
    displayname = "Total Cost"
    value = Quantity * Unit_Price
    visibility = true
)
```

## Auto Number Field

Auto-incrementing numeric field. NO `must have` or `unique` prefix allowed.

```
<Field_Label>
(
    type = autonumber
    displayname = "<name>"
    start index = <int>
)
```

### Example

```
Ticket_ID
(
    type = autonumber
    displayname = "Ticket ID"
    start index = 1
)
```
