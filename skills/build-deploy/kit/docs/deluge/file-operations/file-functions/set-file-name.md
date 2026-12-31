# Set File Name

The **setFileName** function assigns a specific name to a file object.

> **Note:**
>  In Zoho Creator, this function can only be used on files obtained via the `invokeUrl` task, not on files from Zoho Creator fields.

## Syntax

```
<file_variable>.setFileName(<name>);
```

| Parameter         | Data Type | Description                                                                                  |
|-------------------|-----------|----------------------------------------------------------------------------------------------|
| `<file_variable>` | FILE      | The file that needs to be named.                                                             |
| `<name>`          | TEXT      | The name to assign to the file object. Ensure the file name does not contain any restricted characters. |


## Example

Set the name **sampleFile** for a file fetched from the web.

```deluge
response = invokeUrl
[
 url: "http://www.africau.edu/images/default/sample.pdf"
 type: GET
];

response.setFileName("sampleFile");
```
