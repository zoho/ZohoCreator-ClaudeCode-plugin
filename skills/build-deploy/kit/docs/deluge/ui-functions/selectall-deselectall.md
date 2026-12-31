# SelectAll | DeselectAll

The **selectAll** task preselects all choices in a specified multi-select or lookup field (multi-select or checkbox display), and the **deselectAll** task deselects all previously selected choices in these field types.

## Syntax

```
<field_link_name>.selectAll;
<field_link_name>.deselectAll;
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` | FIELD | Link name of the field. |

## Examples

### Example 1: Select all

```deluge
if(Register_all)
{
    Games.selectAll();
}
```

### Example 2: Deselect all

```deluge
if(Reset_selection)
{
    Games.deselectAll();
}
```

## Notes

- Supported field types: Multi Select, Checkbox, Lookup (with display type Multi Select or Checkbox).
