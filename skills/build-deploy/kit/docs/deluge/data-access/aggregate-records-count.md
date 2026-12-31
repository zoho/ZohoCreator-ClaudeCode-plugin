# Count

The **count** function in Zoho Creator's Deluge scripting language returns the count of values (including empty strings) that a specified field holds from records fetched using a mandatory criteria. It can be applied to any Zoho Creator field type. If the field is not specified, the function returns the count of fetched records. It is supported in all workflow events.

> **Important:** `<criteria>` is mandatory. In actual syntax, the criteria expression must be enclosed within square brackets — `[<criteria>]`.

**Return type:** Number.

## Syntax

```
<variable> = <form_link_name><criteria>.count(<field_link_name>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | Number | Variable that will hold the returned count value. |
| `<form_link_name>` | STRING | Link name of the form from which records will be fetched. |
| `<criteria>` | - | Criteria based on which records will be fetched. Mandatory. |
| `count(<field_link_name>)` | FIELD | Link name of the field to which the count function will be applied. Optional. |

## Example

```
EmployeeDetails = Employees [ ID != 0 ].count(phone_number);
```

## Note

- String field types (except Users, Name, Address, and Integration) and the Radio field type, if saved without a value, are stored as empty strings and will be counted as such.
- The Name and Address fields must be specified without their subfields.
- Multi Select, Dropdown, Radio, and Checkbox field types return the count of selected choices.
- To fetch all records of a specified form, use the criteria:

  ```
  [ID != 0]
  ```

  Fetching all records should be done only when absolutely necessary, as it can cause performance issues due to increased load.
