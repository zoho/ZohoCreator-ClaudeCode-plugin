# Distinct

The **distinct** function in Zoho Creator's Deluge scripting language returns a list of unique values of a specified field from records fetched using a mandatory criteria. It can be applied to all field types. It is supported in all workflow events.

> **Important:** `<criteria>` is mandatory. In actual syntax, the criteria expression must be enclosed within square brackets — `[<criteria>]`.

**Return type:** List.

## Syntax

```
<variable> = <form_link_name><criteria>.distinct(<field_link_name>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | List | Variable which will hold the returned list. |
| `<form_link_name>` | STRING | Link name of the form from which the records will be fetched. |
| `<criteria>` | - | Criteria based on which records will be fetched. Mandatory. |
| `distinct(<field_link_name>)` | FIELD | Link name of the field to which the **distinct** function will be applied. Applicable to all field types. |

## Example

```
EmployeeDetails = Employees [ ID != 0 ].distinct(age);
```

## Note

- To fetch all records of the specified form, use the criteria:

  ```
  [ID != 0]
  ```

- Fetching all records should be done only when absolutely necessary, as it can generate a load that may cause performance issues.
