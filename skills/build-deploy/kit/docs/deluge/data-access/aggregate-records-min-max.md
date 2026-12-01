# Maximum and Minimum

The **maximum** and **minimum** functions in Zoho Creator's Deluge scripting language return the largest and smallest value of a specified field from records fetched using a mandatory criteria. They can be applied to Number, Percent, Currency, Decimal, Formula (numeric), Date, and Date-time fields. Both are supported in all workflow events.

> **Important:** `<criteria>` is mandatory. In actual syntax, the criteria expression must be enclosed within square brackets — `[<criteria>]`.

**Return type:** Number / Decimal / Date-time

## Syntax

```
<variable> = <form_link_name><criteria>.maximum(<field_link_name>);
<variable> = <form_link_name><criteria>.minimum(<field_link_name>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | Number / Decimal / Date-time | Variable to hold the returned value. |
| `<form_link_name>` | STRING | Link name of the form from which records are fetched. |
| `<criteria>` | - | Criteria to filter records. Mandatory. |
| `maximum(<field_link_name>)` / `minimum(<field_link_name>)` | FIELD | Applies the aggregate function on the specified field. Supported field types: Number, Percent, Currency, Decimal, Formula (numeric), Date, Date-time. |

## Examples

### Maximum

```deluge
EmployeeDetails = Employees[ID != 0].maximum(age);
```

### Minimum

```deluge
EmployeeDetails = Employees[ID != 0].minimum(age);
```

## Note

- To fetch all records of a specified form, use the criteria:

  ```
  [ID != 0]
  ```

- Fetching all records should be done only when absolutely necessary, as it can cause performance issues due to increased load.
