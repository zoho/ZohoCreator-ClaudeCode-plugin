# Enable | Disable

The **Disable** Deluge task disables a specified field on a form, graying it out and preventing user input. The **Enable** Deluge task reverses the disable action. Both tasks support mainform fields, subform fields, and subform fields in a specific row.

## Syntax

Mainform field:

```
disable <field_link_name>;
enable <field_link_name>;
```

Subform field:

```
disable <subform_link_name>.<subform_field_link_name>;
enable <subform_link_name>.<subform_field_link_name>;
```

Subform field in a specific row (only in subform actions — add row, delete row, or user input):

```
disable row.<subform_field_link_name>;
enable row.<subform_field_link_name>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>`, `<subform_link_name>`, `<subform_field_link_name>` | FIELD | Link name of the field to disable or enable. |

## Examples

### Example 1: Disable a mainform field

```
disable Total_Amount;
```

### Example 2: Disable a subform field in a row

```
disable row.cost;
```

### Example 3: Enable based on a decision box

```
if (category == "experienced") {
    enable experience_in_years;
} else {
    disable experience_in_years;
}
```

## Notes

- **Autonumber** fields cannot be disabled/enabled (not displayed in forms).
- For composite fields like **Name** and **Address**, the main field affects all subfields by default; specify a subfield explicitly (e.g., `disable Name.last_name;`) to target it.
- **Section** field types are not supported.
