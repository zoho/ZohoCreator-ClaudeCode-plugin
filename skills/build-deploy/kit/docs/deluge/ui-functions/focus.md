# Focus

The **Focus** task positions the cursor (insertion pointer) on a specified form field, used during form load or user input events. A form can have multiple focus tasks to direct the cursor between fields as the user fills it in.

## Syntax

Mainform field:

```
focus <field_link_name>;
```

Subform field (in subform workflow):

```
focus row.<subform_field_link_name>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>`, `<subform_field_link_name>` | FIELD | Link name of the field to focus. |

## Examples

### Example 1: Focus a mainform field on load

```
focus Name;
```

### Example 2: Focus a subform field on user input

```
if(Payment_Mode == "Card") 
{ 
   focus row.Card_Number; 
} 
```

### Example 3: Focus based on a condition

```
if(Scanned_Type == "Invoice") 
{ 
   focus invoice; 
} 
else 
{ 
   focus next_field; 
} 
```

## Notes

- Only one field can be focused at a time; with consecutive focus tasks, the last one wins.
- Specify a subfield of a composite field along with the main field (e.g., `focus Name.prefix;`).
- You cannot cross mainform/subform workflow boundaries.
- From a mainform workflow, a subform can be focused but not its fields — on the **On Edit - On Load** event, if the subform has records, focus is set on the first field in the first row.
- A lookup field can be focused but not fields in the looked-up form.
- An integration field can be focused but not fields from the integrated service.
- Unsupported field types: Formula, Auto number, Blueprint, Notes, Section, AI fields like Prediction, Stateless form buttons, and system fields (e.g., Added Time, ID).
