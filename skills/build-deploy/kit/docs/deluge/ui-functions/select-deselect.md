# Select | Deselect

The **select** task selects a specified choice in a single-select, multi-select, or lookup field, and the **deselect** task deselects a previously selected choice.

## Syntax

```
<field_link_name>.select(<expression>);
<field_link_name>.deselect(<expression>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` | FIELD | Link name of the field. |
| `<expression>` | Primitive types / List | Choice(s) to select or deselect. |

## Examples

### Example 1: Select a choice

```deluge
if(Color_selection == null)  
{  
    Color_selection.select("White");  
}
```

### Example 2: Deselect a choice

```deluge
if(Membership_Type != "Premium")
{
    Benefits.deselect("Priority Support");
}
```

## Notes

- If a choice is assigned using `=` and another is set using `select`, the assignment overwrites the `select` task.
- For Radio and Drop Down, specify a single value — if a list is passed, only the last value is selected.
- New values are accepted only if the field's "Allow Other Choice" property is enabled; otherwise they are ignored.
- `<expression>` can be a direct value or an expression evaluating to a value or list.
- For lookup fields, specify the record ID — any other value causes a runtime error.
- Supported field types: Radio, Drop Down, Multi Select, Checkbox, Lookup (all display types).
