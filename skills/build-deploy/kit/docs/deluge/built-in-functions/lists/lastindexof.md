# lastIndexOf()

The **lastIndexOf()** function returns the index of the last occurrence of a specified element within a list. If the element is not found, it returns -1. Index count starts from 0.

**Return type:** Number

## Syntax

```deluge
<variable> = <listVariable>.lastIndexOf(<searchElement>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned index number. |
| `<listVariable>` | LIST | The list variable from which the index of the element is returned. |
| `<searchElement>` | Any datatype | The element whose last occurrence is checked in the list. **Note:** Ensure the value's data type matches the declared type of the list. |

## Examples

```deluge
listVar = {"Creator", "CRM", "Projects"};
lastIndex = listVar.lastIndexOf("Creator");  // returns 0
```
