# equalsIgnoreCase()

The **equalsIgnoreCase()** function compares two strings and returns **True** if they are equal, ignoring case differences. If the strings do not match, it returns **False**.

**Return type:** BOOLEAN

## Syntax

```deluge
<variable> = <string1>.equalsIgnoreCase(<string2>);
```

OR

```deluge
<variable> = equalsIgnoreCase(<string1>, <string2>);
```

| Parameter  | Data type | Description                                      |
|------------|-----------|--------------------------------------------------|
| <variable> | BOOLEAN   | Variable which will contain the boolean value, true or false. |
| <string1>  | TEXT      | The string to be compared with string2.        |
| <string2>  | TEXT      | The string to be compared with string1.        |

## Examples

```deluge
Product = "ZohoCreator";
var = equalsIgnoreCase(Product, "ZohoCreator");     // returns true

Product = "ZohoCreator";
var = equalsIgnoreCase(Product, "Zoho Creator");   // returns false
```
