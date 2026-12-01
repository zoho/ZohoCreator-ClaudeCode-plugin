# clear

The **clear** function is used to empty all elements from a given collection in Deluge scripting. This function removes all key-value pairs or elements, resulting in an empty collection.

## Syntax

```
<collectionVariable>.clear();
```

| Parameter           | Data type  | Description                                         |
|---------------------|------------|-----------------------------------------------------|
| `<collectionVariable>` | COLLECTION | The variable from which key-value pairs or elements will be removed. |

## Examples

```
productVersion = collection("Deluge" : 5, "CRM" : 2, "Mail" : 8);
productVersion.clear();
info productVersion; // Returns {}
```