# deleteAll

The **deleteAll** function in Deluge is used to remove specified elements or values (along with their keys) from a collection. This function helps in managing collections by deleting unwanted data efficiently.

## Syntax

To delete values along with the keys:

```
<collectionVariable>.deleteAll(<valuesList>);
```

OR

To delete elements:

```
<collectionVariable>.deleteAll(<elementsList>);
```

| Parameter           | Data type | Description                                               |
|---------------------|-----------|-----------------------------------------------------------|
| `<collectionVariable>` | COLLECTION | The variable from which key-value pairs or elements will be deleted. |
| `<valuesList>`         | LIST      | Values which will be deleted along with their keys.       |
| `<elementsList>`       | LIST      | Elements which will be deleted from the collection.        |

## Examples

```deluge
products = collection("Creator", "CRM", "Campaigns");   
products.deleteAll({"CRM", "Campaigns"}); // deletes the specified elements from the collection
```

```deluge
productVersion = collection("Creator" : 5, "CRM" : 2);   
productVersion.deleteAll({2}); // deletes the specified key along with its value from the collection
```