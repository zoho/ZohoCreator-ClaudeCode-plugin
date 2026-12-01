# Fetch content from a file

The **content** attribute returns the content of the file uploaded in the specified Zoho Creator file upload field. 

**Return Type:** TEXT

> **Note:**
> This attribute is applicable only to files uploaded using the **file upload** field in **Zoho Creator**.

>  This task can extract file content up to **5 MB**. Some older accounts allow up to **50 MB**, which will eventually be reduced without affecting existing scripts.

> Text-based files (e.g., `.txt`, `.csv`) return content accurately; binary files (e.g., `.pdf`) may return junk values.

## Syntax

```
<variable> = <field_link_name>.content;
```

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` | TEXT | The link name of the file upload field. |


## Example

Fetch the content of the file uploaded in a file upload field named `fileUpload`.

```
file_content = fileUpload.content;
```
