# Fetch records

The **fetch record** Deluge task retrieves records from a specified form that match a given criteria. Fetched records may appear sorted by the "added time" (oldest first) system field, but this order is not guaranteed — use the `sort` parameter if you need a specific sequence. This task is applicable for all workflow events.

> **Important:** `<criteria>` is mandatory. In actual syntax, the criteria expression must be enclosed within square brackets — `[<criteria>]`.

**Return type:** Collection of records.

## Syntax

To fetch records which meet a criteria:

```
<variable> = <form_link_name><criteria>;
```

To fetch records which meet a criteria, and sort them in ascending order based on a field:

```
<variable> = <form_link_name><criteria> sort by <field_link_name>;
```

To fetch records which meet a criteria, and sort them in descending order based on a field:

```
<variable> = <form_link_name><criteria> sort by <field_link_name> desc;
```

To fetch records within a specified range, which meet a criteria:

```
<variable> = <form_link_name><criteria> range from <start_index> to <end_index>;
```

To fetch records within a specified range, which meet a criteria, and sort them in ascending order based on a field:

```
<variable> = <form_link_name><criteria> sort by <field_link_name> range from <start_index> to <end_index>;
```

To fetch records within a specified range, which meet a criteria, and sort them in descending order based on a field:

```
<variable> = <form_link_name><criteria> sort by <field_link_name> desc range from <start_index> to <end_index>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | Collection | Collection variable holding the collection of records. |
| `<form_link_name>` | FORM | Link name of the form from which the records will be fetched. |
| `<criteria>` | Any data type | Criteria based on which records will be fetched. |
| `<field_link_name>` | FIELD | Link name of the field based on which records will be sorted. **Note:** A lookup field sorts records based on record ID. |
| `<start_index>` | Number | Start index of the range of records to be fetched. Either **0** or **1** may be specified as the index number of the first record. If 0 is specified, the last index is numbered from 0. If 1 or greater, the last index is numbered from 1. For example, for records A (index 1), B (2), C (3), D (4), E (5): Range from 0 to 3 fetches A, B, C, D; Range from 1 to 4 fetches A, B, C, D; Range from 2 to 4 fetches B, C, D. |
| `<end_index>` | Number | Last index of the range of records to be fetched, inclusive. Negative index values will cause a runtime error. |

### `sort by` and `range` clauses (focused syntax)

The `sort by` and `range` clauses are appended to the base fetch syntax. Use only what you need:

```
... sort by <field_link_name>                                   // ascending sort (default)
... sort by <field_link_name> desc                              // descending sort
... sort by <field1>, <field2>, <field3>                        // multiple fields (comma-separated)
... range from <start_index> to <end_index>                     // range only
... sort by <field_link_name> range from <start_index> to <end_index>   // combined
```

- **Multiple sort fields:** `sort by` supports multiple fields provided as comma-separated values — e.g., `sort by name, age desc`.
- **Order matters:** when both clauses are used, `sort by` must come before `range`.

## Examples

1. Extract a specified field value from the most recently added record:

   ```
   EmployeeDetails = Employees [ ID != 0] sort by Added_Time desc;
   info EmployeeDetails.<field_link_name>;  // picks up the first record from the collection
   ```

2. Fetch all records where the "age" field value is "25" from the Employees form:

   ```
   EmployeeDetails = Employees [ age == "25" ];
   ```

3. Fetch all records where the "name" field value is "Edward Thomas" or "Robert Frost" from the Poets_Form form:

   ```
   poets = {"Edward Thomas", "Robert Frost"};
   Poet_Details = Poets_Form [ name in poets ];
   ```

4. Fetch all records where the "name" field value is "Jon Berryman" and update the name to "John Berryman":

   ```
   EmployeeDetails = Employee[name == "Jon Berryman"];
   for each employee in EmployeeDetails
   {
       employee.name = "John Berryman";
   }
   ```

5. Fetch all records (since no record has ID 0), sort them by their Names, and fetch only the first 3 records (range from 0 to 2):

   ```
   EmployeeDetails = Employee[ID != 0] sort by name range from 0 to 2;
   ```

## Limitations due to behavioral updates

- **Sorting:** Cannot sort by **Multi Select**, **Multi Select lookup**, **Existing Subform**, **Inline Subform**, or **Check Box** fields. Cannot sort by **Name** and **Address** composite fields, or **Added_Location** and **Modified_Location** system composite fields.

- **Criteria with composite fields:** The left and right expressions in criteria cannot contain **Name**, **Address**, **Added_Location**, or **Modified_Location** composite fields if they are present in the same form.

- **Parent-child criteria:** In criteria using the format `<parent field>.<child field>`, the left expression cannot contain:
  - Parent field types: Multi Select Lookup, Existing Subform, Inline Subform.
  - Child field types: Multi Select, Multi Select Lookup, Existing Subform, Inline Subform, Check Box.

- **Multi Select comparisons:**
  - A Multi Select field cannot be compared with a single select field.
  - The left and right expressions cannot contain these Multi Select field types: **Lookup (Multi Select)**, **Existing Subform**, **Inline Subform**, **Check Box**.
  - In operator-based criteria, the left expression cannot contain the above field types, and the right expression cannot have more than six elements in the list.

- **contains() function:** Cannot have more than one search string when applied to **Multi Select**, **Check Box**, **Multi Select Lookup**, **Subform**, or **SingleSelect_Lookup.MultiSelectField** (single select lookup field referencing a multi select field) fields.

## Composite fields in criteria

| Field | Allowed subfields | Behavior |
|-------|------------------|----------|
| **Name** | `prefix`, `first_name`, `last_name`, `suffix` | Subfields must be specified in criteria. Direct comparison without subfields is allowed only when comparing with values fetched from another Name field. |
| **Address** | `address_line_1`, `address_line_2`, `district_city`, `state_province`, `postal_Code`, `country`, `longitude`, `latitude` | Subfields must be specified in criteria. Direct comparison without subfields is allowed only when comparing with values fetched from another Address field. |
| **Users** | `User_name`, `email` (both case-insensitive) | Used without a subfield, defaults to checking the username. |
| **Subform** | Depends on the referenced form's structure | Used without a subfield, compares with the subform record ID. |
| **Lookup** | Depends on the referenced form's structure | Used without a subfield, compares with the linked record ID. |

If multiple Name or Address fields exist in the form, subsequent subfields are appended with numbers starting from 1 (e.g., `Name.prefix`, `Name.prefix1`, `Name.prefix2`).

## Note

- To fetch all records of the specified form, use criteria `[ID != 0]`. Use this only when absolutely necessary, as it may cause performance issues.
- When using both `sort` and `range` parameters, `sort` must come before `range`.
