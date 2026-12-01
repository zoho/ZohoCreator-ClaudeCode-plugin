# deleteKey

The **deleteKey** function removes an element from a collection either by specifying the key or by specifying the index of the element. This function helps in managing collections by deleting key-value pairs or elements based on their position.

## Syntax

To delete a key-value pair based on the key:

```
<collectionVariable>.deleteKey(<key>);
```

OR

To delete an element based on its index:

```
<collectionVariable>.deleteKey(<elementIndex>);
```

| Parameter           | Data type  | Description                                                                                  |
|---------------------|------------|----------------------------------------------------------------------------------------------|
| `<collectionVariable>` | COLLECTION | The variable from which a key-value pair or element will be deleted.                         |
| `<key>`             | Primitive  | The key to be deleted along with its value. Must be of a primitive data type. No action is taken if the key is not found. |
| `<elementIndex>`    | NUMBER     | The index of the element to be deleted. Index starts from 0. A runtime error occurs if index is invalid. |

## Examples

```deluge
productVersion = collection("Creator" : 5, "CRM" : 2);
productVersion.deleteKey("CRM"); // deletes the specified key along with its value
```

```deluge
products = collection("Creator", "CRM", "Campaigns");
products.deleteKey(1); // deletes the element "CRM"
```