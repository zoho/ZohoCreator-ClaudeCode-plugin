# Hide | Show

The **hide** Deluge task hides a specified field on a form, and the **show** Deluge task unhides it. Both tasks support mainform fields, subform fields, and subform fields in a specific row.

## Syntax

Mainform field:

```
hide <field_link_name>;
show <field_link_name>;
```

Subform field:

```
hide <subform_link_name>.<subform_field_link_name>;
show <subform_link_name>.<subform_field_link_name>;
```

Subform field in a specific row (only in subform actions — add row, delete row, or user input of a subform field):

```
hide row.<subform_field_link_name>;
show row.<subform_field_link_name>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>`, `<subform_link_name>`, `<subform_field_link_name>` | FIELD | Link name of the field to hide or show. |

## Examples

### Example 1: Hide/show based on user input

```
if(Contact_Mode == "Email") 
{ 
    hide Phone_Number; 
} 
else 
{ 
    show Phone_Number; 
}
```

### Example 2: Hide/show a subform field in a row

```
if(Manufactured_by != "third-party") 
{ 
    hide row.product_code; 
} 
else 
{ 
    show row.product_code; 
}
```

## Notes

- **Autonumber** fields cannot be used (not displayed in a form).
- For composite fields like **Name** and **Address**, the main field applies to all subfields by default; specify a subfield (e.g., `hide Name.last_name;`) to target it.
- Hiding/showing a **Section** field applies to all fields in that section.
- Hiding only affects UI visibility — the data remains accessible via developer tools.
