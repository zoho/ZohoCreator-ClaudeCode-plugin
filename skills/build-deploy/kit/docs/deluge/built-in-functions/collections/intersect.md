# intersect

The **intersect** function returns the common elements present in two given collections. It is useful for finding the overlap between two lists or sets of data.

## Return Type

- LIST

## Syntax

```
<variable> = <collectionVariable1>.intersect(<collectionVariable2>);
```

| Parameter             | Data type  | Description                                      |
|----------------------|------------|------------------------------------------------|
| `<variable>`         | LIST       | Variable which will hold the returned list.    |
| `<collectionVariable1>` `<collectionVariable2>` | COLLECTION | Collections from which the common elements will be returned. |

## Examples

```
products1 = collection("Creator", "CRM", "Books");
products2 = collection("Creator", "CRM", "Mail");
info products1.intersect(products2); // returns "Creator", "CRM"
```