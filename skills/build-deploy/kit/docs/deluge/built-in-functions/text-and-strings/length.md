# length()

The **length()** function returns the number of characters in a given string, including spaces. **len()** is an alias of length() and can be used interchangeably.

**Return type:** NUMBER

## Syntax

```deluge
<variable> = <string>.length();

OR

<variable> = length(<string>);
```

| Parameter  | Data type | Description                                   |
|------------|-----------|-----------------------------------------------|
| <variable> | NUMBER    | Variable which will contain the count of characters. |
| <string>   | TEXT      | The string whose number of characters will be returned. |

## Examples

```deluge
text = "Create database applications with Zoho Creator";
textLength = text.length();  // returns 46
textLength = text.len();     // returns 46
```
