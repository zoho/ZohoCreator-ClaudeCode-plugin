# removeAllAlpha()

The **removeAllAlpha()** function removes all alphabetic characters from a given string and returns the remaining characters, including spaces and special characters. If the input string contains only letters, the function returns an empty string.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.removeAllAlpha();
```
OR
```plaintext
<variable> = removeAllAlpha(<string>);
```

| Parameter  | Data type | Description                                               |
|------------|-----------|-----------------------------------------------------------|
| <variable> | TEXT      | Variable that will contain the returned string.           |
| <string>   | TEXT      | The string from which all alphabetic characters will be removed. |

## Examples

```deluge
Product = "Zoho Creator 5";
newText = Product.removeAllAlpha();  // returns " 5"
```
