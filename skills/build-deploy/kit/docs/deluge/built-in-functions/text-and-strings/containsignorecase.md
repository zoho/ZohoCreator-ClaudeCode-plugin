# containsIgnoreCase()

The **containsIgnoreCase()** function checks whether a string contains a specified substring, ignoring case differences. It returns **True** if the main string contains the search string, and **False** otherwise.

**Return type:** BOOLEAN

## Syntax

```deluge
<variable> = <string>.containsIgnoreCase(<searchString>);
```

OR

```deluge
<variable> = containsIgnoreCase(<string>, <searchString>);
```

| Parameter        | Data type | Description                                      |
|------------------|-----------|--------------------------------------------------|
| `<variable>`     | BOOLEAN   | Variable that will contain the boolean result. |
| `<string>`       | TEXT      | The main string to be searched.                 |
| `<searchString>` | TEXT      | The substring to search for within the main string. |

## Examples

```deluge
Product = "Zoho Creator";
boolVal = Product.containsIgnoreCase("creator");    // returns true
```
