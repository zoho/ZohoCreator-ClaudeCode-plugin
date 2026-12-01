# right()

The **right()** function extracts a specified number of characters from the right end of a given string.

**Return type:** TEXT

## Syntax

```plaintext
<variable> = <string>.right(<number>);
```

| Parameter  | Data type | Description                                                      |
|------------|-----------|------------------------------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned string value.           |
| <string>   | TEXT      | The string from which the characters will be returned.           |
| <number>   | NUMBER    | The number of characters to return. If this exceeds the string length or is negative, a runtime error occurs. |

## Examples

```plaintext
product_name = "Zoho Creator";
text = product_name.right(7);  // returns "Creator"
```
