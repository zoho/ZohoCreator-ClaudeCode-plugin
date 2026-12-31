# endsWithIgnoreCase()

The **endsWithIgnoreCase()** function checks whether a string ends with a specified substring, ignoring case differences. It returns **True** if the search string is found at the end, and **False** otherwise.

**Return type:** BOOLEAN

## Syntax

```plaintext
<variable> = <string>.endsWithIgnoreCase(<searchString>);
```

OR

```plaintext
<variable> = endsWithIgnoreCase(<string>, <searchString>);
```

| Parameter        | Data type | Description                                         |
|------------------|-----------|-----------------------------------------------------|
| `<variable>`     | BOOLEAN   | Variable that will contain the boolean result.      |
| `<string>`       | TEXT      | The string to be checked.                            |
| `<searchString>` | TEXT      | The substring to check if it is at the end of `<string>`. |

## Examples

```deluge
Product = "Zoho Creator";
boolVal = endsWithIgnoreCase(Product, "creator");  // returns true
```
