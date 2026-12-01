# Set File Type

The **setFileType** function assigns a specific file type to a file object. When sending an HTTP request using the `invokeUrl` task, the file is treated as the assigned type.

> **Note:**
> This function does not convert the file's actual content to the new type — it only sets the file type metadata. If the actual file type and the assigned file type are incompatible, users may encounter issues opening the file.

>  This function is applicable to all Zoho services except Zoho Creator.

## Syntax

```
<file_variable>.setFileType(<type>);
```

| Parameter         | Data Type | Description                                                                       |
|-------------------|-----------|-----------------------------------------------------------------------------------|
| `<file_variable>` | FILE      | The file for which the file type needs to be specified.                           |
| `<type>`          | TEXT      | The file type to set for the file object. Allowed values: any valid file type (e.g., `pdf`, `jpg`). |


## Example

Fetch a PDF file from the web and set its file type to `pdf`.

```deluge
response = invokeUrl
[
 url: "http://www.africau.edu/images/default/sample.pdf"
 type: GET
];

response.setFileType("pdf");
```
