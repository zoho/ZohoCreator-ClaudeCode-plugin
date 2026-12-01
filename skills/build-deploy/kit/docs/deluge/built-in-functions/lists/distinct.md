# distinct()

The **distinct()** function filters a list and returns a new list containing only the unique values from the original list.

**Return type:** List

## Syntax

```
<variable> = <listVariable>.distinct();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | LIST | Variable which will contain the returned list. |
| `<listVariable>` | LIST | The list from which only unique elements will be returned. |

## Examples

```deluge
listVar = {"1", 1, 1, 2, 2, 3};
uniqueList = listVar.distinct();
Info uniqueList;
// returns {1, 1, 2, 3}
```
