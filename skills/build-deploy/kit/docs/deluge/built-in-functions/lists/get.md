# get()

The **get()** function retrieves an element from a list at a specified index. Index starts from 0. Specifying a negative index or an index exceeding the list size will cause a runtime error.

**Return type:** Depends on the data type of the element returned from the list.

## Syntax

```deluge
<variable> = <listVariable>.get(<indexValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | Any datatype | Variable that will contain the returned element. |
| `<listVariable>` | LIST | The list variable from which the element at the specified index will be returned. |
| `<indexValue>` | NUMBER | The index of the element to be returned. Must be a non-negative number and less than the list size. |

## Examples

```deluge
listVar = {"Creator", "CRM", {"Projects", "Reports"}};
elementValue = listVar.get(2);  // returns {"Projects", "Reports"}
```
