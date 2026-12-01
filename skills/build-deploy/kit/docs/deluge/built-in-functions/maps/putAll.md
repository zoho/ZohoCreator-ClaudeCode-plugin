# putAll()

The **putAll()** function merges two map variables by adding all key-value pairs from one map into another. If duplicate keys exist, the values in the first map are overwritten by those from the second map.

## Syntax

```
<mapVariableOne>.putAll(<mapVariableTwo>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<mapVariableOne>` | KEY-VALUE | The map variable to which the key-value pairs will be added. |
| `<mapVariableTwo>` | KEY-VALUE | The map variable from which key-value pairs will be copied. If a duplicate key exists, its value will overwrite the existing value in `<mapVariableOne>`. |

## Examples

```deluge
mapOne = {"Product": "Creator", "Version": 5};
mapTwo = {"Company": "Zoho", "Country": "India"};
mapOne.putAll(mapTwo);  // Now mapOne contains {"Product": "Creator", "Version": 5, "Company": "Zoho", "Country": "India"}
```
