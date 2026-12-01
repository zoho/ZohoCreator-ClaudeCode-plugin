# containKey()

The **containKey()** function checks whether a specified key exists within a given map variable. It returns a boolean value: true if the key is found, and false otherwise. This search is case-sensitive.

**Return type:** Boolean

## Syntax

```
<variable> = <mapVariable>.containKey(<searchKey>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | BOOLEAN | Variable that will store the returned boolean value. |
| `<mapVariable>` | KEY-VALUE | The map variable in which the key will be searched. |
| `<searchKey>` | TEXT | The key to be searched for in the map variable. |

## Examples

```deluge
mapVar = {"Product" : "Creator", "Company" : "Zoho"};
boolVal = mapVar.containKey("product");        // returns false
newBoolVal = mapVar.containKey("Product");     // returns true
```
