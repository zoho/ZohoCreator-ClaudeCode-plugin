# Get File Content

The **getFileContent** function retrieves the content of a specified file as text.

**Return Type:** TEXT

> **Note:**
> This function is best suited for text-based files such as `.txt` and `.csv`.

>  In Zoho Creator, this function works only on files fetched using the `invokeUrl` task, not on files from file upload fields. To get content from files uploaded in file upload fields, use the [\[content\]](../file-attributes/content.md) attribute.

## Syntax

```
<response> = <file_object>.getFileContent();
```

| Parameter       | Data Type | Description                                       |
|-----------------|-----------|---------------------------------------------------|
| `<file_object>` | FILE      | The file object whose content is to be fetched.   |


## Example

Fetch a file from a URL using `invokeUrl` and retrieve its content using `getFileContent`.

```deluge
fileVariable = invokeUrl
[
  url: "http://insight.dev.schoolwires.com/HelpAssets/C2Assets/C2Files/C2ImportCalEventSample.csv"
  type: GET
];

response = fileVariable.getFileContent();
```
