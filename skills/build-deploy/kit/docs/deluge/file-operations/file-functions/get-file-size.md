# Get File Size

The **getFileSize** function retrieves the size of a specified file in bytes.

**Return Type:** TEXT (size in bytes)

> **Note:**
>  In Zoho Creator, this function works only on files fetched using the `invokeUrl` task, not on files fetched directly from Zoho Creator fields.

## Syntax

```
<response> = <file_object>.getFileSize();
```

| Parameter       | Data Type | Description                                    |
|-----------------|-----------|------------------------------------------------|
| `<file_object>` | FILE      | The file object whose size is to be fetched.   |


## Example

Fetch a file from a URL and get its size in bytes.

```deluge
fileVariable = invokeUrl
[
    url: "http://insight.dev.schoolwires.com/HelpAssets/C2Assets/C2Files/C2ImportCalEventSample.csv"
    type: GET
];

response = fileVariable.getFileSize(); // returns 545 (bytes)
```
