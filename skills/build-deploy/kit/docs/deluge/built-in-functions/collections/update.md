# update

The **update** function allows you to modify the value of a specified key or element within a collection. It can either update an existing key-value pair or replace an element at a given index in the collection.

## Syntax

To update the value of a key:

```
<collectionVariable>.update(<key>, <updateValue>);
```

OR

To update an element by its index:

```
<collectionVariable>.update(<elementIndex>, <updatedValue>);
```

### Parameters

| Parameter           | Data type   | Description                                                                                  |
|---------------------|-------------|----------------------------------------------------------------------------------------------|
| `<collectionVariable>` | COLLECTION  | The collection variable in which the value of a key or an element will be updated.          |
| `<key>`             | All Data Types | The key whose value will be updated. If a new key is specified, the key-value pair will be added as a new pair. |
| `<elementIndex>`    | NUMBER      | The index of the element to be updated with a new value. If the specified index does not exist, a runtime error will occur. |
| `<updatedValue>`    | All Data Types | The value that will replace the existing value.                                             |

## Examples

```deluge
products = collection("Creator", "CRM", "Campaigns");  
products.update(2, "Analytics"); // replaces "Campaigns" with "Analytics"
info products;
// Returns: Creator,CRM,Analytics
```

```deluge
productVersion = collection("Creator" : 5, "CRM" : 2);
productVersion.update("CRM", 3); // replaces the value 2 with 3
info productVersion;
// Returns: {"Creator":5,"CRM":3}
```