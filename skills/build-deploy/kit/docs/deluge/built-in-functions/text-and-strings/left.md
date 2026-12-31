# left()

The **left()** function extracts a specified number of characters from the beginning of a given string.

**Return type:** TEXT

## Syntax

```
<variable> = <string>.left(<number>);
```

| Parameter  | Data type | Description                                                                                      |
|------------|-----------|--------------------------------------------------------------------------------------------------|
| <variable> | TEXT      | Variable which will contain the returned string value.                                         |
| <string>   | TEXT      | The string from which the characters will be returned.                                         |
| <number>   | NUMBER    | The number of characters to return. If the number exceeds the string length, a runtime error occurs. Negative values return the full string. |

## Examples

```deluge
product_name = "Zoho Creator";
newText = product_name.left(4);       // returns "Zoho"
```
