# Set Charset

The **setCharset** function assigns a Charset to a file object, which is then applied when the file is sent in an HTTP request using the `invokeUrl` task.

> **Note:**
>  In Zoho Creator, this function can only be applied to files fetched using the `invokeUrl` task, not on files fetched from Zoho Creator fields.

## Syntax

```
<file_variable>.setCharSet(<charset>);
```

| Parameter         | Data Type | Description                                                                                |
|-------------------|-----------|--------------------------------------------------------------------------------------------|
| `<file_variable>` | FILE      | The file object to which the charset will be set.                                          |
| `<charset>`       | TEXT      | The Charset to set for the file. Allowed values: any supported Charset (e.g., `UTF-16`).   |


## Example

Set the Charset to **UTF-16** for a file fetched from the web.

```deluge
response = invokeUrl
[
  url: "http://www.africau.edu/images/default/sample.pdf"
  type: GET
];

response.setCharSet("UTF-16");
```
