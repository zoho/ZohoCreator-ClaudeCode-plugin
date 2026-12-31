# keys()

The **keys()** function extracts all the keys from a given map variable and returns them as a list.

**Return type:** List

## Syntax

```
<variable> = <mapVariable>.keys();
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | List | Variable which will contain the returned list. |
| `<mapVariable>` | KEY-VALUE | The map variable from which the keys will be returned. |

## Examples

```deluge
mapVar = {"Product" : "Zoho Creator", "Version" : 5};
listVar = mapVar.keys();
info listVar;
// returns Product,Version
```

```deluge
mapVar = {{"Creator", "CRM"} : "Products", "Zoho" : "Company"};
listVar = mapVar.keys();
info listVar;
// returns {"Creator", "CRM"}, Zoho
```

```deluge
mapVar = {1 : "Number", "a" : "Alphabet"};
listVar = mapVar.keys();
info listVar;
// returns 1,a
```
