# containsValue

The **containsValue** function checks whether a specified value exists within a collection. It returns **true** if the value is found, and **false** otherwise. This function performs a case-sensitive search.

## Return Type

- BOOLEAN

## Syntax

```
<variable> = <collectionVariable>.containsValue(<value>);
```

| Parameter           | Data type   | Description                                      |
|---------------------|-------------|------------------------------------------------|
| `<variable>`        | BOOLEAN     | Variable to store the returned boolean value.  |
| `<collectionVariable>` | COLLECTION | The collection in which to search for the value. |
| `<value>`           | Any Data Type | The value to search for in the collection.     |

## Examples

```
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
info productVersion.containsValue(2); // Returns true
```