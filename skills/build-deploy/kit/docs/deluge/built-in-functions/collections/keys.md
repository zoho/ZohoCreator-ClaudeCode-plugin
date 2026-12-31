# keys

The **keys** function retrieves all the keys or elements from a given collection in Deluge scripting. It returns these keys as a list, allowing you to access or manipulate the keys separately from their associated values.

## Return Type

- LIST

## Syntax

```
<variable> = <collectionVariable>.keys();
```

| Parameter           | Data type  | Description                                      |
|---------------------|------------|------------------------------------------------|
| `<variable>`        | LIST       | Variable which will hold the returned list.    |
| `<collectionVariable>` | COLLECTION | The variable from which the keys or elements will be returned. |

## Examples

```
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
info productVersion.keys(); // returns "Creator", "CRM", "Mail"
```

```
products = collection("Creator", "CRM", "Mail");
info products.keys(); // returns "Creator", "CRM", "Mail"
```