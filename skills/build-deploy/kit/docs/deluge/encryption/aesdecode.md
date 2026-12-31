# aesDecode

The **aesDecode** function decrypts text that was encrypted using AES with a 256-bit key.

**Return type:** TEXT

## Syntax

```
<variable> = zoho.encryption.aesDecode(<encryption_key>, <encrypted_value>, <encryption_iv>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<encryption_key>` | TEXT | The key used during encryption of the text. |
| `<encrypted_value>` | TEXT | The encrypted text to be decrypted. |
| `<encryption_iv>` (Optional) | TEXT | Initialization vector for stronger security. Must be exactly 16 characters. The same IV used during encryption must be provided here. |

## Examples

```
info zoho.encryption.aesDecode("passkey", "yf/u6N0HjKWXFFHIEKzG23+CM+BoL4RBPNb4mc0G3hw5q6xPe9KSpUd62Z5sjjSE"); 
// Returns "This is a secret"

info zoho.encryption.aesDecode("passkey", "5GzwCtoMcLE83Mmt4okldDoddwF7E07kKqSQHLSBPSw=", "0000000000000000"); 
// Returns "This is a secret"
```
