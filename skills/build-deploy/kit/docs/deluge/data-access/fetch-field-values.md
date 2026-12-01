# Fetch field values

The **fetch field value** Deluge task retrieves field values from records in a Zoho Creator form that meet a given criteria. By default, it returns the field value from the first record in the collection; appending `.getall()` returns a list of all values of the specified field across matching records. This task is applicable for all workflow events.

**Return type:** Field's data type by default; **List** with `.getall()`.

**Note:** Fetched records may appear sorted by the "added time" (oldest first) system field, but this order is not guaranteed — use the `sort` parameter if you need a specific sequence.

## Syntax

**Fetch from the first matching record:**

```
<variable> = <form_link_name>[<criteria>].<field_link_name>;
```

**Fetch all values as a list (with `.getall()`):**

```
<variable> = <form_link_name>[<criteria>].<field_link_name>.getall();
```

**With sort** (ascending; add `desc` for descending):

```
<variable> = <form_link_name>[<criteria>].<field_link_name> sort by <field_link_name>;
<variable> = <form_link_name>[<criteria>].<field_link_name> sort by <field_link_name>.getall();
```

**With range:**

```
<variable> = <form_link_name>[<criteria>].<field_link_name> range from <start_index> to <end_index>;
<variable> = (<form_link_name>[<criteria>].<field_link_name> range from <start_index> to <end_index>).getall();
```

**With sort + range** (sort must come before range):

```
<variable> = <form_link_name>[<criteria>].<field_link_name> sort by <field_link_name> range from <start_index> to <end_index>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | Field value / List | Holds the fetched value(s). |
| `<form_link_name>` | FORM | Link name of the form from which records will be fetched. |
| `<criteria>` | Any data type | Criteria based on which records are fetched. |
| `<field_link_name>` | FIELD | Link name of the field whose value(s) will be retrieved. |
| `sort by <field_link_name>` | FIELD | Link name of the field used to sort records. |
| `<start_index>` | NUMBER | Start index of the range. Either **0** or **1** may be specified as the first record index. If 0 is specified, the last index is numbered from 0; if 1 or greater, from 1. For example, for records A (1), B (2), C (3), D (4), E (5): range from 0 to 3 fetches A,B,C,D; range from 1 to 4 fetches A,B,C,D; range from 2 to 4 fetches B,C,D. |
| `<end_index>` | NUMBER | Last index of the range, inclusive. Negative index values cause a runtime error. |

## Examples

1. Fetch the value of the "name" field from the first record after sorting by age:

   ```
   EmployeeDetails = Employee[ID != 0].name sort by age;
   ```

2. Fetch all employee IDs where designation matches a value:

   ```
   EmployeeName = Employee[Designation == "Member Technical Staff"].ID.getall();
   Employee_Name:ui.add(EmployeeName);
   ```

## Note

- To fetch all records of the specified form, use criteria `[ID != 0]`. Use this only when absolutely necessary, as it may cause performance issues.
- When using both `sort` and `range` parameters, `sort` must come before `range`.
- The **Name** and **Address** fields do not work with the `sort by` parameter.
