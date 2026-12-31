# Clear items

The **clear items** Deluge task removes all choices in a specified single-select, multi-select, or lookup field.

## Syntax

```
clear <field_link_name>;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` | FIELD | Link name of the field in which choices will be cleared. |

## Example

```deluge
if(Get_Bright_Colors)  
{  
    addColors = {"white", "orange", "yellow"};  
}  
else  
{  
    addColors = {"Brown", "Black", "Grey"};  
}  
clear colors;  
colors:ui.add(addColors);
```

## Notes

- `clear` only hides the choices from appearing — it does not delete them from the database.
- It is advisable to use `clear` before `add` to ensure choices are cleared before new ones are added.
- Supported field types: Radio, Drop Down, Multi Select, Checkbox, Lookup (all display types).
