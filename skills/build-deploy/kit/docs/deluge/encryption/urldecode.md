# urlDecode()

The **urlDecode()** function takes an encoded text as an argument and returns it after decoding.

**Return type:** TEXT

## Syntax

```
<variable> = zoho.encryption.urlDecode(<string>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<string>` | TEXT | The text to be decoded. |

## Example

```
urlString = zoho.encryption.urlDecode("https%3A%2F%2Fwww.zoho.com");
// returns "https://www.zoho.com"
```
