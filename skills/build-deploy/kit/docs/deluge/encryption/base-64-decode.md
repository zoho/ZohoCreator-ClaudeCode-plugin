# Base 64 Decode

The **zoho.encryption.base64Decode** task decodes text that is encoded in base 64 format.

**Return type:** TEXT

## Syntax

```
<response> = zoho.encryption.base64Decode(<encoded_text>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<encoded_text>` | TEXT | The base 64 encoded text to be decoded. |

## Example

```
response = zoho.encryption.base64Decode("am9obkB6eWxrZXIuY29t");
```

Returns: `john@zylker.com`
