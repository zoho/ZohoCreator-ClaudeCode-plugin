# urlEncode()

The **urlEncode()** function takes a text argument and returns the URL-encoded version. Special characters are converted to percent-encoded representations. Space characters are encoded as **%20**. Only TEXT data type is accepted; other data types return null.

**Return type:** TEXT

## Syntax

```
<variable> = zoho.encryption.urlEncode(<string>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<string>` | TEXT | The text to be encoded. |

## Example

```
urlString = zoho.encryption.urlEncode("https://www.zoho.com/creator");
// returns "http%3A%2F%2Fwww.zoho.com%2Fcreator"
```
