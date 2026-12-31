# MD5 encryption

The **zoho.encryption.md5** task returns the hash corresponding to the given text, generated using the MD5 algorithm.

**Return type:** TEXT

## Syntax

```
<response> = zoho.encryption.md5(<data>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<data>` | TEXT | The source text whose corresponding hash needs to be computed. |

## Example

```
response = zoho.encryption.md5("hello");
```

Returns: `5d41402abc4b2a76b9719d911017c592`
