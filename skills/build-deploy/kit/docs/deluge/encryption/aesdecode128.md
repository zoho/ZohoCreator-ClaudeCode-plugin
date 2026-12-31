# aesDecode128

The **aesDecode128** function decrypts text that was encrypted using AES with a 128-bit key.

**Return type:** TEXT

## Syntax

```
<variable> = zoho.encryption.aesDecode128(<encryption_key>, <encrypted_value>, <encryption_iv>, <iteration_count>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<encryption_key>` | TEXT | The key used during encryption of the text. |
| `<encrypted_value>` | TEXT | The encrypted text to be decrypted. |
| `<encryption_iv>` (Optional) | TEXT | Initialization vector for stronger security. Must be 16 characters. The same IV used during encryption must be provided here. |
| `<iteration_count>` (Optional) | TEXT | Number of times the function is repeated to produce the final encryption key. Defaults to 0 if omitted. Cannot exceed 200 when `<encryption_iv>` is null. |

## Examples

```
info zoho.encryption.aesDecode("passkey", "yf/u6N0HjKWXFFHIEKzG23+CM+BoL4RBPNb4mc0G3hw5q6xPe9KSpUd62Z5sjjSE"); 
// Returns "This is a secret"

encryption = zoho.encryption.aesDecode128("passkey", "pWBt7NM4llIu0n9gES91lR5fXNaAG/mx5UNPtJY0Bv8=", "a00000000000000b", 201);
info encryption;                  
// Returns "This is a secret"
```
