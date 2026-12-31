# put()

The **put()** function is used to add a key-value pair to a map variable. If the specified key already exists in the map, its value will be updated with the new value provided.

## Syntax

```
<mapVariable>.put(<key>, <value>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<mapVariable>` | KEY-VALUE | The map to which the key-value pair will be added. |
| `<key>` | Primitive datatypes | The key to be added to the map. If a duplicate key is specified, its value will be overwritten. |
| `<value>` | Any datatype | The value to be added to the map. |

## Examples

```deluge
Products = map();
Products.put("Creator", 4);
Products.put("CRM", 3);
Products.put("Creator", 5);  // Now the map will contain {"Creator" : 5, "CRM" : 3}
```
