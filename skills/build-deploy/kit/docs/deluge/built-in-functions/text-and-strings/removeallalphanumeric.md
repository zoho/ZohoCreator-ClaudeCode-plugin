# removeAllAlphaNumeric()

The **removeAllAlphaNumeric()** function removes all alphanumeric characters (letters and digits) from a given string and returns the remaining characters, including spaces and special characters. If the input string contains only alphanumeric characters, the function returns an empty string.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.removeAllAlphaNumeric();
```

OR

```plaintext
<variable> = removeAllAlphaNumeric(<string>);
```

| Parameter  | Data type | Description                                               |
|------------|-----------|-----------------------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned string.          |
| <string>   | TEXT      | The string from which all alphanumeric characters will be removed. |

## Examples

```deluge
Product = "Zoho Creator 5 is here!";

newText = Product.removeAllAlphaNumeric();  // returns " !"
```
