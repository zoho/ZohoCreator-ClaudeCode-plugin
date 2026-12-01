# containsKey

The **containsKey** function checks whether a specified key or index value exists within a collection. It returns **true** if the key or index is found, and **false** otherwise. This function performs a case-sensitive search.

## Return Type

- BOOLEAN

## Syntax

To check if a key is present in a collection:

```
<variable> = <collectionVariable>.containsKey(<key>);
```

Or, to check if an index value is present in a collection:

```
<variable> = <collectionVariable>.containsKey(<index>);
```

### Parameters

| Parameter           | Data type                     | Description                                      |
|---------------------|-------------------------------|------------------------------------------------|
| `<variable>`        | BOOLEAN                       | Variable to hold the returned boolean value.   |
| `<collectionVariable>` | COLLECTION                   | The collection in which to search for the key or index. |
| `<key>`             | Primitive datatypes | The key to search for in the collection. |
| `<index>`           | NUMBER                        | The index value to search for in the collection.|

## Examples

```deluge
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
info productVersion.containsKey("CRM"); // Returns true
```

```deluge
productVersion = collection("Creator", "CRM", "Mail");
info productVersion.containsKey(3); // Returns false
```