# contains()

The **contains()** function checks whether a specified element exists within a given list. It returns a boolean value: `true` if the element is found, and `false` otherwise. This search is case-sensitive and type-sensitive.

**Return type:** Boolean

## Syntax

```
<variable> = <listVariable>.contains(<searchElement>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | BOOLEAN | Variable that will store the returned boolean value. |
| `<listVariable>` | LIST | The list in which to search for the element. |
| `<searchElement>` | Any datatype | The element to search for in the list. **Note:** Ensure the value's data type matches the declared type of the list.  |

## Examples

```deluge
listVar = {1, "2", "Zoho", "Creator", {"version":5}, {"India", "USA", "Australia"}};

a = listVar.contains("1");          // returns false
b = listVar.contains(2);            // returns false
c = listVar.contains("zoho");       // returns false
d = listVar.contains("Creator");    // returns true
e = listVar.contains("version");    // returns false
f = listVar.contains({"Version" : 5}); // returns false
g = listVar.contains({"India"});    // returns false
```
