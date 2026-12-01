# For each record

The **for each record** Deluge task iterates through a Zoho Creator form's records, optionally filtered by a criteria.

> **Important:** `<criteria>` is mandatory when `sort by` or `range` is used with the iteration.

> In actual syntax, the criteria expression must be enclosed within square brackets — `[<criteria>]`. For example: `for each emp in Employees[ID != 0]`.

**Note:** The fetched records may appear sorted by the system "added time" field (oldest first), but this order is not guaranteed or stable over time. If you require a specific sequence, use the `sort` parameter.

## Syntax

Basic iteration through records meeting a criteria:

```
for each <loop_variable> in <form_link_name><criteria>;
```

Iteration with ascending sort by a field:

```
for each <loop_variable> in <form_link_name><criteria> sort by <field_link_name>;
```

Iteration with descending sort by a field:

```
for each <loop_variable> in <form_link_name><criteria> sort by <field_link_name> desc;
```

Iteration through records within a specified range:

```
for each <loop_variable> in <form_link_name><criteria> range from <start_index> to <end_index>;
```

Iteration with ascending sort and range:

```
for each <loop_variable> in <form_link_name><criteria> sort by <field_link_name> range from <start_index> to <end_index>;
```

Iteration with descending sort and range:

```
for each <loop_variable> in <form_link_name><criteria> sort by <field_link_name> desc range from <start_index> to <end_index>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<loop_variable>` | - | Variable to hold an individual record for each iteration. Any variable name can be used without prior declaration. Avoid reusing the same loop variable name in nested loops. |
| `<form_link_name>` | STRING | Link name of the form from which records will be fetched. |
| `<criteria>` | - | Criteria based on which records will be fetched. Optional for plain iteration; mandatory when `sort by` or `range` is used. |
| `sort by <field_link_name>` | FIELD | Link name of the field to sort records by. Defaults to ascending order if `asc` or `desc` is not specified. |
| `range from <start_index> to <end_index>` | - | Specifies the index range of records to fetch. Both 0 and 1 can be used as the first record index. If 0 is used as the start index, the last index is also zero-based. If 1 or greater is used, the last index is one-based. For example, with records A(1), B(2), C(3), D(4), E(5): `range from 0 to 3` fetches A, B, C, D; `range from 1 to 4` fetches A, B, C, D; `range from 2 to 4` fetches B, C, D. |
| `<start_index>` | NUMBER | Start index of the range. Negative values cause runtime errors. |
| `<end_index>` | NUMBER | End index of the range. Negative values cause runtime errors. |

### `sort by` and `range` clauses (focused syntax)

The `sort by` and `range` clauses are appended to the base iteration syntax. Use only what you need:

```
... sort by <field_link_name>                                   // ascending sort (default)
... sort by <field_link_name> desc                              // descending sort
... sort by <field1>, <field2>, <field3>                        // multiple fields (comma-separated)
... range from <start_index> to <end_index>                     // range only
... sort by <field_link_name> range from <start_index> to <end_index>   // combined
```

- **Multiple sort fields:** `sort by` supports multiple fields provided as comma-separated values — e.g., `sort by name, age desc`.
- **Order matters:** when both clauses are used, `sort by` must come before `range`.

## Supported events

| Event | Triggers |
|-------|----------|
| Created | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Created or Edited | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Edited | On Load, On Validate, On Success, On User Input, Subform on Add Row, Subform on Delete Row |
| Deleted | On Validate, On Success |

Also available in: **On a Scheduled Date**, **During Approval Process**, **During Payment Process**, **Custom Function**, and **Action item in report**.

## Examples

### Iterate all records and display a field

```deluge
for each EmployeeDetails in Employees  
{  
    info EmployeeDetails.Name;  
}
```

### Iterate with criteria and send email

```deluge
for each employee in Employees [dateOfJoining = zoho.currentDate.subYear(1)]  
{  
    sendmail[  
        from: zoho.adminuserid  
        to: employee.emailID  
        subject: "Work Anniversary"  
        message: "Here's wishing you a very happy work anniversary."  
    ]  
}
```

### Iterate with sort and range

```deluge
for each employeeDetails in Employees [ID != 0] sort by name range from 0 to 2  
{  
    info employeeDetails.name;  
}
```

## Note

- To fetch all records of a form, use the criteria `[ID != 0]`. Fetching all records can cause performance issues and should be done only when necessary.
- When using both `sort` and `range` parameters, the `sort` parameter must come before the `range` parameter.
