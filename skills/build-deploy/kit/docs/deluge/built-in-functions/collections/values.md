# values

The **values** function in Deluge returns a list of all the values or elements contained within a collection. This function extracts only the values from key-value pairs or elements from a collection and returns them as a list.

## Return Type

- LIST

## Syntax

```
<variable> = <collectionVariable>.values();
```

| Parameter           | Data type  | Description                                      |
|---------------------|------------|------------------------------------------------|
| `<variable>`        | LIST       | Variable which will hold the returned list.    |
| `<collectionVariable>` | COLLECTION | The variable from which the values or elements will be returned. |

## Examples

```deluge
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
info productVersion.values(); // Returns 5, 2, 8
```

```deluge
products = collection("Creator", "CRM", "Mail");
info products.values(); // Returns "Creator", "CRM", "Mail"
```