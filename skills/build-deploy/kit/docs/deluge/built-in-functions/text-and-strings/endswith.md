# endsWith()

The **endsWith()** function checks whether a string ends with a specified substring. It returns **True** if the main string ends with the search string, and **False** otherwise. This function performs a case-sensitive comparison.

**Return type:** BOOLEAN

## Syntax

```deluge
<variable> = <string>.endsWith(<searchString>);
```

or

```deluge
<variable> = endsWith(<string>, <searchString>);
```

| Parameter        | Data type | Description                                      |
|------------------|-----------|--------------------------------------------------|
| `<variable>`     | BOOLEAN   | Variable to store the boolean result (true/false). |
| `<string>`       | TEXT      | The main string to check.                        |
| `<searchString>` | TEXT      | The substring to check for at the end of the main string. |

## Examples

```deluge
Product = "Zoho Creator";
var = endsWith(Product, "Creator");    // returns true

Product = "Zoho Creator";
var = endsWith(Product, "creator");    // returns false
```
