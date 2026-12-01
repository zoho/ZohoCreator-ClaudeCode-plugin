# isEmpty

The **isEmpty** function checks whether a given expression is empty. It returns **true** if the expression is empty, and **false** otherwise. This function can be used with various data types such as text, list, map, or collection.

**Return type:** BOOLEAN

## Syntax

```
<variable> = <expression>.isEmpty();
```

| Parameter    | Data type                      | Description                                         |
|--------------|--------------------------------|-----------------------------------------------------|
| <variable>   | BOOLEAN                        | Variable that will contain the returned boolean value. |
| <expression> | Any data type | Variable holding the expression to be checked for emptiness. |

## Examples

```deluge
listVar = {"Projects", "Mail", {"Zoho Creator", "Zoho CRM"}};
info listVar.isEmpty(); // returns false
```

```deluge
collVar = Collection();
info collVar.isEmpty(); // returns true
```

```deluge
mapVar = Map({"key1":"value1", "key2":"value2"});
mapVar = {};
info mapVar.isEmpty(); // returns true
```

```deluge
textVar = " ";
info textVar.isEmpty(); // returns false
```
