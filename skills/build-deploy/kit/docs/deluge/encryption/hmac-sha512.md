# HMAC-SHA512

The **zoho.encryption.hmacsha512** task returns the hash corresponding to the given text generated using the HMAC-SHA512 algorithm.

**Return type:** TEXT

## Syntax

```
<response> = zoho.encryption.hmacsha512(<key>, <data>, <output_type>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<key>` | TEXT | The secret key used to generate the hash. |
| `<data>` | TEXT | The source text whose corresponding hash needs to be computed. |
| `<output_type>` (Optional) | TEXT | The format in which the generated hash is represented. Defaults to **base64**. Allowed values: **base64**, **hex**, **binary**. |

## Example 1: Generate hash in base64 format

```
response = zoho.encryption.hmacsha512("Use me to generate hash", "My#New#Password");
```

Returns: `fFalDr8XbmROiuumTKy42UgjPYTMbSR3iguegpoHFiqYp+6/5ZeehG0yW43m8BrFRn/g7qe0jTM3JhJQzVEs4Q==`

## Example 2: Generate hash in hexadecimal format

```
response = zoho.encryption.hmacsha512("Use me to generate hash", "My#New#Password", "hex");
```

Returns: `7c56a50ebf176e644e8aeba64cacb8d948233d84cc6d24778a0b9e829a07162a98a7eebfe5979e846d325b8de6f01ac5467fe0eea7b48d3337261250cd512ce1`
