# remove()

The **remove()** function is used to delete a specified key and its associated value from a map variable. If the key does not exist in the map, the original map is returned unchanged.

## Syntax

```
<mapVariable>.remove(<key>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<mapVariable>` | KEY-VALUE | The map variable from which the key-value pair will be removed. |
| `<key>` | Primitive datatypes | The key to be removed along with its value. |

## Examples

```deluge
details = {"Company": "Zoho", "Product": "Creator", "Version": 5};
details.remove("Version");
// Now the map variable details will have {"Company": "Zoho", "Product": "Creator"}
```
