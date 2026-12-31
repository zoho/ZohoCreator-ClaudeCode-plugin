# duplicate

The **duplicate** function extracts and returns elements from a specified range within a collection, between the given start index (inclusive) and end index (non-inclusive). If no indices are provided, it duplicates and returns the entire collection.

## Return Type

- LIST

## Syntax

```
<variable> = <collectionVariable>.duplicate(<startIndex>, <endIndex>);
```

| Parameter          | Data type  | Description                                                                                      |
|--------------------|------------|------------------------------------------------------------------------------------------------|
| `<variable>`       | LIST       | Variable which will hold the returned list.                                                    |
| `<collectionVariable>` | COLLECTION | Variable from which the elements in the specified indices will be returned.                    |
| `<startIndex>`, `<endIndex>` (optional) | NUMBER     | The start and end indices of the elements to be duplicated. Index starts from 0. If `endIndex` is greater than the list size, a runtime error will occur. If indices are not specified, the entire list is duplicated and returned. |

## Examples

```
products1 = collection("Creator", "CRM", "Books");
info products1.duplicate(0, 1); // Returns "Creator"
```