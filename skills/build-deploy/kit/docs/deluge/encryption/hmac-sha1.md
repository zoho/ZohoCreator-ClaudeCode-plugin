# HMAC-SHA1

The **zoho.encryption.hmacsha1** task returns the hash corresponding to the given text generated using the HMAC-SHA1 algorithm.

**Return type:** TEXT

## Syntax

```
<response> = zoho.encryption.hmacsha1(<key>, <data>, [<output_type>]);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<key>` | TEXT | The secret key with which the hash needs to be generated. |
| `<data>` | TEXT | The source text whose corresponding hash needs to be computed. |
| `<output_type>` (Optional) | TEXT | The type in which the generated hash needs to be represented. Default is **base64**. Allowed values: **hex**. |

## Example

```
response = zoho.encryption.hmacsha1("Use me to generate hash", "My#New#Password");
```

Returns: `VK9VMxdsbxZBLHKgSEZYMEUlURs=`
