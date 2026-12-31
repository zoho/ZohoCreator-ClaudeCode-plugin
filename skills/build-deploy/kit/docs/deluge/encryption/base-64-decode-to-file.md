# Base 64 Decode To File

The **zoho.encryption.base64DecodeToFile** task decodes text that is encoded in base 64 format and converts the decoded content into a file.

**Return type:** FILE

## Syntax

```
<response> = zoho.encryption.base64DecodeToFile(<encoded_text>, <file_name>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<encoded_text>` | TEXT | The base 64 encoded text to decode. **Note:** In Zoho Creator, the input cannot exceed 50 MB. In other services, it cannot exceed 25 MB. |
| `<file_name>` | TEXT | The name of the file to be created. |

## Example 1

```
response = zoho.encryption.base64DecodeToFile("U3Vuc2hpbmU=", "Sample File");
```

- `response` is the FILE object containing the decoded data.

## Example 2


```
sample_file = invokeUrl
[
    url: "http://www.africau.edu/images/default/sample.pdf"
    type: GET
];

text_to_decode = zoho.encryption.base64Encode(sample_file);

response = zoho.encryption.base64DecodeToFile(text_to_decode, "Sample File");
```
