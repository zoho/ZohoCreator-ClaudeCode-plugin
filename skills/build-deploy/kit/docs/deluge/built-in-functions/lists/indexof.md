# indexOf()

The **indexOf()** function returns the index of the first occurrence of a specified element within a list. If the element is not found, it returns -1. Index count starts from 0.

**Return type:** Number

## Syntax

```
<variable> = <listVariable>.indexOf(<searchElement>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable that will contain the returned index number. |
| `<listVariable>` | LIST | The list variable in which the element's index is searched. |
| `<searchElement>` | Any datatype | The element whose first occurrence index is to be found. **Note:** Ensure the value's data type matches the declared type of the list. |

## Examples

```deluge
listVar = {"Creator", "CRM", "Projects"};
firstIndex = listVar.indexOf("Creator");  // returns 0
```
