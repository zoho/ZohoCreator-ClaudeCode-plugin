# remove()

The **remove()** function removes an element from a list at a specified index and returns that element. Index starts from 0.

**Return type:** Text

## Syntax

```
<variable> = <listVariable>.remove(<indexValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | TEXT | Variable that will contain the returned value (the removed element). |
| `<listVariable>` | LIST | The list variable from which the element will be removed and returned. |
| `<indexValue>` | NUMBER | The index of the element to be removed. Must be zero or a positive number less than the list size. Negative values or values exceeding the list size will cause a runtime error. |

## Examples

```deluge
Product = {"Creator", "CRM", "Projects"};
element = Product.remove(1);  // 'element' contains "CRM"
info Product;                 // 'Product' list now contains "Creator", "Projects"
```
