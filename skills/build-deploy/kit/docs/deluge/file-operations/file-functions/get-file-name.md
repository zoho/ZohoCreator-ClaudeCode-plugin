# Get File Name

The **getFileName** function retrieves the name of a specified file object.

**Return Type:** TEXT

> **Note:**
>  In Zoho Creator, this function works only on files fetched using the `invokeUrl` task, not on files uploaded via Zoho Creator fields. To get the name of a file uploaded in a file upload field, use the [actualName](../file-attributes/actualname.md) attribute instead.

## Syntax

```
<response> = <file_object>.getFileName();
```

| Parameter       | Data Type | Description                                    |
|-----------------|-----------|------------------------------------------------|
| `<file_object>` | FILE      | The file object whose name is to be fetched.   |


## Example

Fetch a file from the cloud and retrieve its name.

```deluge
fileVariable = invokeUrl
[
  url: "https://sample-videos.com/img/Sample-png-image-100kb.png"
  type: GET
];

response = fileVariable.getFileName(); // returns "Sample-png-image-100kb.png"
```
