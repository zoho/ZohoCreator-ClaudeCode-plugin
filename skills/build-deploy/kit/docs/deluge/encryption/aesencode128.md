# aesEncode128

The **aesEncode128** function encrypts a given text using the AES algorithm with a 128-bit key.

**Return type:** TEXT

## Syntax

```
<variable> = zoho.encryption.aesEncode128(<encryption_key>, <encryption_value>, <encryption_iv>, <iteration_count>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<encryption_key>` | TEXT | The key used for encryption. Must be used during decryption. Can contain up to 16 characters. |
| `<encryption_value>` | TEXT | The text to be encrypted. Cannot exceed 500 KB when `<encryption_iv>` is null. |
| `<encryption_iv>` (Optional) | TEXT | Initialization vector for stronger security. Must be exactly 16 characters. The same IV must be used during decryption. |
| `<iteration_count>` (Optional) | TEXT | Number of times the function is repeated to produce the final encryption key. Defaults to 0 if omitted. Cannot exceed 200 when `<encryption_iv>` is null. |

## Examples

```
info zoho.encryption.aesEncode("passkey","This is a secret");               
// Returns "birQ6wvRvqy8IKsE0kb/Y2Mqf1oLp3yVaHDRhQjvAS5wt5ykJLM4OufE/GQoHhWy"

encryption = zoho.encryption.aesEncode128("passkey","This is a secret","a00000000000000b",201);
info encryption;                         
// Returns "pWBt7NM4llIu0n9gES91lR5fXNaAG/mx5UNPtJY0Bv8="
```
