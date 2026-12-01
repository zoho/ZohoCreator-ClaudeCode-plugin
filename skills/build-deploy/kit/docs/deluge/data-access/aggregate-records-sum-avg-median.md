# Sum, Average, and Median

The **sum**, **average** (`avg`), and **median** functions in Zoho Creator's Deluge scripting language compute aggregate values from records fetched using a mandatory criteria. All three apply to Number, Percent, Currency, Decimal, and numeric Formula fields, and are supported in all workflow events.

| Function | Returns |
|----------|---------|
| `sum` | Total of all values of the specified field. |
| `avg` | Mean value of the specified field. |
| `median` | Median of the specified field. The function fetches records, sorts them in ascending order by the field, and returns the middle record's value (odd count) or the average of the two middle values (even count). |

> **Important:** `<criteria>` is mandatory. In actual syntax, the criteria expression must be enclosed within square brackets — `[<criteria>]`.

**Return type:** Number / Decimal

## Syntax

```
<variable> = <form_link_name><criteria>.sum(<field_link_name>);
<variable> = <form_link_name><criteria>.avg(<field_link_name>);
<variable> = <form_link_name><criteria>.median(<field_link_name>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | Number/ Decimal | Variable holding the returned value. |
| `<form_link_name>` | FORM | Link name of the form from which records will be fetched. |
| `<criteria>` | - | Criteria based on which records will be fetched. Mandatory. |
| `sum(<field_link_name>)` / `avg(<field_link_name>)` / `median(<field_link_name>)` | FIELD | Applies the aggregate function on the specified numeric field. |

## Examples

### Sum

```deluge
EmployeeDetails = Employees[ID != 0].sum(amount);
```

### Average

```deluge
EmployeeDetails = Employees[ID != 0].avg(age);
```

### Median

```deluge
EmployeeDetails = Employees[ID != 0].median(age);
```

## Note

- To fetch all records from a form, use the criteria:

  ```
  [ID != 0]
  ```

- Fetching all records should be done only when necessary, as it can cause performance issues due to increased load.
