# Base 64 Encode

The **zoho.encryption.base64Encode** task encodes data to base 64 format.

**Return type:** TEXT

## Syntax

```
<response> = zoho.encryption.base64Encode(<data>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<data>` | TEXT / FILE | The input data to be encoded. |

## Example 1: Encode a text to base 64 format

```
response = zoho.encryption.base64Encode("john@zylker.com");
```

Returns: `am9obkB6eWxrZXIuY29t`

## Example 2: Encode a file to base 64 format

```
// Fetch a file from the web
sample_file = invokeUrl
[
  url: "http://www.africau.edu/images/default/sample.pdf"
  type: GET
];

// Encode the file content
response = zoho.encryption.base64Encode(sample_file);
```
