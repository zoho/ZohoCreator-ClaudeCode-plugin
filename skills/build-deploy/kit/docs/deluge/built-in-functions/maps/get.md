# get()

The **get()** function retrieves the value associated with a specified key from a map variable. If the key does not exist in the map, the function returns null.

**Return type:** Depends on the data type of the value associated with the specified key.

## Syntax

```
<variable> = <mapVariable>.get(<searchKey>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | Any datatype | Variable to store the returned value. |
| `<mapVariable>` | Key-Value | The map variable from which the value is retrieved. |
| `<searchKey>` | Any datatype | The key whose corresponding value is returned. |

## Examples

```deluge
mapVar = {"Product" : "Creator", "Company" : "Zoho"};
boolVal = mapVar.get("Creator");        // returns null
newBoolVal = mapVar.get("Product");     // returns "Creator"
info boolVal;
info newBoolVal;
```
