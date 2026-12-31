# removeAll()

The **removeAll()** function removes elements from one list that are present in another list. If an element is not found, the original list is returned as is.

## Syntax

```
<listVariable>.removeAll(<removeListVariable>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<listVariable>` | LIST | The list variable from which the elements present in `<removeListVariable>` will be removed. |
| `<removeListVariable>` | LIST | The elements present in this list will be removed from `<listVariable>`. |

## Examples

```deluge
Products = {"Creator", "CRM", "Projects"};
removeProducts = {"CRM", "Projects"};
Products.removeAll(removeProducts);  // Now Products will contain {"Creator"}
```
