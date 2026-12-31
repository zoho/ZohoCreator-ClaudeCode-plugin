# Get File Type

The **getFileType** function retrieves the MIME type of a specified file.

**Return Type:** TEXT (MIME type)

> **Note:**
>  In Zoho Creator, this function works only on files fetched via the `invokeUrl` task.

## Syntax

```
<response> = <file_object>.getFileType();
```

| Parameter       | Data Type | Description                                    |
|-----------------|-----------|------------------------------------------------|
| `<file_object>` | FILE      | The file object whose type is to be fetched.   |


## Example

Fetch a file from the cloud and return its file type.

```deluge
fileVariable = invokeUrl
[
  url: "https://sample-videos.com/img/Sample-png-image-100kb.png"
  type: GET
];

response = fileVariable.getFileType(); // returns "image/png"
```
