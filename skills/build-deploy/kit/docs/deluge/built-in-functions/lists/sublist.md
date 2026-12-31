# subList()

The **subList()** function extracts a portion of a list based on specified start and end indices. It returns a new list containing elements from the start index up to, but not including, the end index. Index starts from 0.

**Return type:** List

## Syntax

```
<variable> = <listVariable>.subList(<start_index>, <end_index>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | LIST | Variable that will contain the returned list. |
| `<listVariable>` | LIST | The list from which elements will be extracted. |
| `<start_index>` | NUMBER | The starting index from which elements will be returned. Must be non-negative. |
| `<end_index>` | NUMBER | The index up to which elements will be returned (excluding this index). If omitted, returns all elements from `<start_index>` to the end of the list. Must not exceed the list length. |

## Examples

```deluge
listVar = {1, 2, 3, 4};
newListVar = listVar.subList(0, 3);  // returns {1, 2, 3}
```
