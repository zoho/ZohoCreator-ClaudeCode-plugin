# Add | Append

The **Add** task replaces all existing choices in a single-select, multi-select, or lookup field with the specified choices, while the **Append** task adds new choices without removing existing ones.

## Syntax

To add items:

```
<field_link_name>:ui.add(<expression>);
```

To append items:

```
<field_link_name>:ui.append(<expression>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` | FIELD | Link name of the field to which choices need to be added or appended. |
| `<expression>` | Primitive types / LIST | Choice(s) to be added or appended. |

## Examples

### Example 1: Add choices to a drop-down

```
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

### Example 2: Append a choice

```
product:ui.append("Zoho Cliq");
```

### Example 3: Dynamically populate a picklist

```
clear States; 
statelist = States[Country_Name == input.Countries] sort by State; 
States:ui.add(statelist.ID.getall());
```

### Example 4: Dynamically populate a picklist in a subform

```
itemlist = Products[Category == row.Category] sort by Product_Code;  
clear row.Items;  
row.Items:ui.append(itemlist.Product_Code.getall());
```

## Notes

- Only the first `ui.add` in a Deluge script clears the existing choices and adds the new ones. Any subsequent `ui.add` calls in the same script will append items instead of clearing.
- It is recommended to use the **clear** task before **add** to ensure choices are cleared before adding new ones.
- The same choice cannot be added or appended twice.
- Supported field types: Radio, Drop Down, Multi Select, Checkbox, Lookup (all display types).
- `<expression>` can be a single value, a list variable, or an expression evaluating to a value or list. For lookup fields, the record ID must be specified; otherwise, a runtime error occurs.
