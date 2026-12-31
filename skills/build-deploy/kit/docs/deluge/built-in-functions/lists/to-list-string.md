# toListString

The **toListString** function converts a comma-separated string into a list, where each element of the created list is of type text.

**Return type:** List

## Syntax

```
<variable> = <expression>.toListString();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | LIST | Variable that will contain the created list. |
| `<expression>` | TEXT | The set of values to be converted into a list of text items. |

## Examples

```deluge
number_text = "1,2,3,4,5";
items = number_text.toListString(); // items is now assigned a list with elements - "1", "2", "3", "4", "5"
```
