# SHA1 Encryption

The **zoho.encryption.sha1** task returns the hash value corresponding to the given text, generated using the SHA1 algorithm.

**Return type:** TEXT

## Syntax

```
<response> = zoho.encryption.sha1(<data>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<data>` | TEXT | The source text whose corresponding hash value needs to be computed. |

## Example

```
response = zoho.encryption.sha1("hello");
```

Returns: `aaf4c61ddcc5e8a2dabede0f3b482cd9aea9434d`
