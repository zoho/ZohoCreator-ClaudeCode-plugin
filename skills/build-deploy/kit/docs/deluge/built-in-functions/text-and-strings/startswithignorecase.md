# startsWithIgnoreCase()

The **startsWithIgnoreCase()** function checks whether a given string begins with a specified search string, ignoring case differences. It returns **True** if the search string is found at the beginning, and **False** otherwise.

**Return type:** BOOLEAN

## Syntax

```deluge
<variable> = <string>.startsWithIgnoreCase(<searchString>);
```

OR

```deluge
<variable> = startsWithIgnoreCase(<string>, <searchString>);
```

| Parameter        | Data type | Description                                         |
|------------------|-----------|-----------------------------------------------------|
| `<variable>`     | BOOLEAN   | Variable which will contain the returned boolean value. |
| `<string>`       | TEXT      | The main string which may start with the searchString. |
| `<searchString>` | TEXT      | The search string to check at the beginning of the main string. |

## Examples

```deluge
Product = "Zoho Creator";
var = startsWithIgnoreCase(Product, "zoho");  // returns true
```
