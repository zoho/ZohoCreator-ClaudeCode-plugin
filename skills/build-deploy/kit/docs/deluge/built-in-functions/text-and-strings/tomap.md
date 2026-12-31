# toMap

The **toMap** function converts a JSON formatted text string into a key-value pair map. If the text is not in valid JSON format, a runtime error will be thrown. The size of the text must be less than 5 MB.

**Return type:** KEY-VALUE

## Syntax

```
<variable> = <json_text>.toMap();
```

| Parameter   | Data type | Description                                                                                  |
|-------------|-----------|----------------------------------------------------------------------------------------------|
| <variable>  | KEY-VALUE | The variable that will store the converted key-value pairs.                                 |
| <json_text> | TEXT      | The JSON formatted text to be converted.                                                    |

## Examples

```
products = "{company:Zoho, product:Creator}";
info products.toMap(); // Returns the key-value pair {"product":"Creator","company":"Zoho"}
```
