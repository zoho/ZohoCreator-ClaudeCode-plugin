# startsWith()

The **startsWith()** function checks whether a given string begins with a specified search string. It returns **True** if the search string is found at the beginning, and **False** otherwise. This function performs a case-sensitive search.

**Return type:** BOOLEAN

## Syntax

```plaintext
<variable> = <string>.startsWith(<searchString>);
```

OR

```plaintext
<variable> = startsWith(<string>, <searchString>);
```

| Parameter        | Data type | Description                                         |
|------------------|-----------|-----------------------------------------------------|
| `<variable>`     | BOOLEAN   | Variable which will contain the returned boolean value. |
| `<string>`       | TEXT      | The main string which may start with the searchString. |
| `<searchString>` | TEXT      | The search string to check at the start of the main string. |

## Examples

```deluge
Product = "Zoho Creator";
var = startsWith(Product, "Zoho");     // returns true

Product = "Zoho Creator";
var = startsWith(Product, "zoho");     // returns false
```
