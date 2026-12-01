# aesEncode

The **aesEncode** function encrypts a given text using the AES algorithm with a 256-bit key.

**Return type:** TEXT

## Syntax

```
<variable> = zoho.encryption.aesEncode(<encryption_key>, <encryption_value>, <encryption_iv>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<encryption_key>` | TEXT | The key used during encryption. **Note:** The same key must be used for decryption. |
| `<encryption_value>` | TEXT | The text to be encrypted. |
| `<encryption_iv>` (Optional) | TEXT | Initialization vector for stronger security. Must be 16 characters long. The same IV must be used for decryption. |

## Examples

```
info zoho.encryption.aesEncode("passkey", "Confidential details");
// Returns "F0JOCSWN0Eb2Y//llSoROcsQxHihYnMwCuJSywFaaigEJzQdjnznq7+rSUXy6JlG"

info zoho.encryption.aesEncode("passkey", "Confidential details", "0000000000000000");
// Returns "AR+ygx+et18UNeIltGh82NBgPQx6Y0hWbEcgN3NVbJA="
```
