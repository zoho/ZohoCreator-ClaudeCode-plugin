# insertAll

The **insertAll** function allows you to add multiple elements or key-value pairs to an existing collection in Deluge. It supports inserting either a list of elements or a list of key-value pairs, depending on the type of the target collection.

## Syntax

To insert key-value pairs:

```
<collectionVariable>.insertAll(<keyValueList>);
```

OR

To insert elements:

```
<collectionVariable>.insertAll(<elementList>);
```

### Parameters

| Parameter           | Data type | Description                                                                                                                                            |
|---------------------|-----------|--------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<collectionVariable>` | Collection | The collection variable to which the list of key-value pairs or elements will be added. If the collection contains key-value pairs, only key-value pairs can be inserted; inserting elements will cause a runtime error. Similarly, if the collection contains elements, only elements can be inserted; inserting key-value pairs will cause a runtime error. |
| `<keyValueList>`       | List      | The list of key-value pairs to be inserted. If a duplicate key is specified, its value will overwrite the existing value; the key will not be duplicated. |
| `<elementList>`        | List      | The list of elements to be inserted.                                                                                                                  |

## Examples

Insert elements into a collection of elements:

```
products = collection("Creator", "CRM", "Campaigns");
products.insertAll({"Analytics", "Connect"}); // inserts "Analytics" and "Connect" to the existing collection
```

Insert key-value pairs into a collection of key-value pairs:

```
productVersion = collection("Creator" : 5);
productVersion.insertAll({"CRM" : 5, "Campaigns" : 2}); // inserts the new key-value pairs to the existing collection
```