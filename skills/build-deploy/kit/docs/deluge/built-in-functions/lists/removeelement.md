# removeElement()

The **removeElement()** function removes a specified element from a given list. If the element is not found, the original list is returned unchanged. For data type-specific lists, the data type of the element must match the list's data type to avoid runtime errors.

## Syntax

```
<listVariable>.removeElement(<searchElement>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<listVariable>` | LIST | The list variable from which the element will be removed. |
| `<searchElement>` | Any datatype | The element to be removed from the list. **Note:** Ensure the value's data type matches the declared type of the list. |

## Examples

```deluge
Product = {"Creator", "CRM", "Projects"};
Product.removeElement("CRM");  // Now the list will contain {"Creator", "Projects"}
```
