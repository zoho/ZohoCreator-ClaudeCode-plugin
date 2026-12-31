# containValue()

The **containValue()** function checks whether a specified value exists within a given map variable. It returns a boolean value: true if the value is found, and false otherwise. This search is case-sensitive.

**Return type:** Boolean

## Syntax

```
<variable> = <mapVariable>.containValue(<searchValue>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | BOOLEAN | Variable that will store the returned boolean value. |
| `<mapVariable>` | KEY-VALUE | The map variable in which the value will be searched. |
| `<searchValue>` | TEXT | The value to search for within the map variable. |

## Examples

```deluge
mapVar = {"Product" : "Creator", "Company" : "Zoho"};
boolVal = mapVar.containValue("creator");        // returns false
newBoolVal = mapVar.containValue("Creator");     // returns true
```
