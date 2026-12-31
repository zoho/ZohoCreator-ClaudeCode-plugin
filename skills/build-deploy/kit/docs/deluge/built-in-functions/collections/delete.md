# delete

The **delete** function in Deluge is used to remove a specified element or a specified value (along with its key) from a collection. This function works differently depending on whether the collection is an index-value collection or a key-value collection.

## Syntax

To delete an element from an **index-value collection**:

```
<collectionVariable>.delete(<value>);
```

To delete an element using its key from a **key-value collection**:

```
<collectionVariable>.delete(<element>);
```

| Parameter           | Data type  | Description                                                                                  |
|---------------------|------------|----------------------------------------------------------------------------------------------|
| `<collectionVariable>` | COLLECTION | The variable from which a key-value pair or an element will be deleted.                      |
| `<value>`           | ANY        | The value to be deleted along with its key. Can be of any data type. No action is taken if the value is not found. |
| `<element>`         | ANY        | The element to be deleted. Can be of any data type. No action is taken if the element is not found. |

## Example

To delete an element from an index-value collection:

```
products = Collection("Creator", "CRM", "Campaigns");   
products.delete("CRM"); 
info products; // Returns "Creator,Campaigns"
```

To delete a value along with its key from a key-value collection:

```
productVersion = Collection("Creator" : 5, "CRM" : 2);
productVersion.delete(2); 
info productVersion; // Returns {"Creator":5}
```

