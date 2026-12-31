# size()

The **size()** function returns the number of key-value pairs present in a given map variable.

**Return type:** Number

## Syntax

```
<variable> = <mapVariable>.size();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | NUMBER | Variable which will contain the returned number. |
| `<mapVariable>` | KEY-VALUE | The map variable whose count of key-value pairs will be returned. |

## Examples

```deluge
mapVar = {"Product" : "Zoho Creator", "Version" : 5};
size = mapVar.size();  // returns 2
```
