# HMAC-SHA256

The **zoho.encryption.hmacsha256** task returns the hash corresponding to the given text generated using the HMAC-SHA256 algorithm.

**Return type:** TEXT

## Syntax

```
<response> = zoho.encryption.hmacsha256(<key>, <data>, <output_type>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<key>` | TEXT | The secret key used to generate the hash. |
| `<data>` | TEXT | The source text whose corresponding hash needs to be computed. |
| `<output_type>` (Optional) | TEXT | The format in which the generated hash is represented. Defaults to **base64**. Allowed values: **base64**, **hex**, **binary**. |

## Example 1: Generate hash in base64 format

```
response = zoho.encryption.hmacsha256("Use me to generate hash", "My#New#Password");
```

Returns: `edYCyxkU4jL2dEjEDO8aUy8WZrpKRvQquNpgKUqe5vA=`

## Example 2: Generate hash in hexadecimal format

```
response = zoho.encryption.hmacsha256("Use me to generate hash", "My#New#Password", "hex");
```

Returns: `79d602cb1914e232f67448c40cef1a532f1666ba4a46f42ab8da60294a9ee6f0`
