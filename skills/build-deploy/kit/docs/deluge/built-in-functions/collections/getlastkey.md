# getLastKey

The **getLastKey** function retrieves the key or index of the last occurrence of a specified value or element within a collection. It is useful for identifying the position of repeated values or elements in collections.

## Return Type

- When searching by value: returns the last matching key in its original data type, or `null` if the value is not found.
- When searching by element: returns a `NUMBER` (index of the last occurrence), or `-1` if the element is not found.

## Syntax

To get the key of a specified value's last occurrence:

```
<variable> = <collectionVariable>.getLastKey(<value>);
```

OR

To get the index value of an element's last occurrence:

```
<variable> = <collectionVariable>.getLastKey(<element>);
```

### Parameters

| Parameter           | Data Type | Description                                                                                  |
|---------------------|-----------|----------------------------------------------------------------------------------------------|
| `<variable>`        | Variable  | Variable to hold the returned key or index value.                                           |
| `<collectionVariable>` | COLLECTION | The collection variable from which the key or index will be returned.                      |
| `<value>`           | As applicable | The value whose key will be returned. Returns `null` if not found.                         |
| `<element>`         | As applicable | The element whose index will be returned. Returns `-1` if not found.                       |

## Examples

```deluge
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 5);
info productVersion.getLastKey(5); // Returns "Mail"
```

```deluge
products = collection("Creator", "CRM", "Creator");
info products.getLastKey("Creator"); // Returns 2
```