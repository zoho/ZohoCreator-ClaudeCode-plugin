# contains()

The **contains()** function checks whether a string includes a specified substring. It returns **True** if the string contains the search string, and **False** otherwise. This function performs a case-sensitive search.

**Return type:** BOOLEAN

## Syntax

```deluge
<variable> = <string>.contains(<searchString>);
```

OR

```deluge
variable = contains(<string>, <searchString>);
```

| Parameter      | Data type | Description                                      |
|----------------|-----------|--------------------------------------------------|
| <variable>     | BOOLEAN   | Variable which will contain the boolean value, true or false. |
| <string>       | TEXT      | The string which may contain the searchString. |
| <searchString> | TEXT      | The string to be searched for in the main string. |

## Examples

```deluge
Product = "Zoho Creator";

check = Product.contains("Creator");    // returns true
check = Product.contains(" ");          // returns true
check = Product.contains("creator ");  // returns false
```
