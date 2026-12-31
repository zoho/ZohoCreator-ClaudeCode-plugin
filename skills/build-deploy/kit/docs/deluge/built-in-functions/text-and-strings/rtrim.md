# rtrim

The **rtrim** function removes all trailing white spaces from the end of the input text and returns the trimmed text.

**Return type:** TEXT

## Syntax

```
<variable> = <input_text>.rtrim();
```

OR

```
<variable> = rtrim(<input_text>);
```

| Parameter    | Data type | Description                                |
|--------------|-----------|-------------------------------------------|
| <variable>   | TEXT      | Variable that will hold the trimmed text   |
| <input_text> | TEXT      | The input text whose trailing white spaces need to be removed |

## Examples

```
text = "   Zoho Deluge   ";
result = text.rtrim(); // returns "   Zoho Deluge"

text_size = text.length(); // returns 17
result_size = result.length(); // returns 14
```
