# ltrim

The **ltrim** function removes all leading white spaces from the beginning of a text string and returns the trimmed text.

**Return type:** TEXT

## Syntax

```
<variable> = <input_text>.ltrim();
```

OR

```
<variable> = ltrim(<input_text>);
```

| Parameter    | Data type | Description                                  |
|--------------|-----------|----------------------------------------------|
| <variable>   | TEXT      | Variable that will hold the trimmed text     |
| <input_text> | TEXT      | The input text whose leading white spaces need to be removed |

## Examples

```
text = "   Zoho";
result = text.ltrim(); // returns "Zoho"

text_size = text.length(); // returns 7
result_size = result.length(); // returns 4
```
