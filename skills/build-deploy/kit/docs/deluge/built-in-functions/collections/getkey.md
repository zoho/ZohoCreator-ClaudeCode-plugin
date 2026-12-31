# getKey

The **getKey** function retrieves the key associated with a specified value in a collection, or the index of a specified element in a collection. It is useful for identifying the position or key of an item within various collection data types.

## Return Type

- When retrieving a key by value: returns the key in its original data type, or `null` if the value is not found.
- When retrieving an index by element: returns a `NUMBER`, or `-1` if the element is not found.

## Syntax

To get the key of a specified value:

```
<variable> = <collectionVariable>.getKey(<value>);
```

OR

To get the index value of an element:

```
<variable> = <collectionVariable>.getKey(<element>);
```

| Parameter           | Data type  | Description                                                                                  |
|---------------------|------------|----------------------------------------------------------------------------------------------|
| `<variable>`        | Any datatype | Variable which will hold the returned value.                                                |
| `<collectionVariable>` | COLLECTION | The variable from which the key or the index will be returned.                              |
| `<value>`           | Any datatype | The value whose key will be returned. Returns `null` if the specified value is not found.  |
| `<element>`         | Any datatype | The element whose index value will be returned. Returns `-1` if the specified element is not found. |

## Examples

```deluge
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
product = productVersion.getKey(5);
info product; // Returns "Creator"
```

```deluge
products = Collection("Creator", "CRM", "Mail");
indexNum = products.getKey("CRM");
info indexNum; // Returns 1
```