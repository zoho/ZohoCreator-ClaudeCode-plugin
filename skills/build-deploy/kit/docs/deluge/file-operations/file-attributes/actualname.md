# Fetch name of a file

The **actualname** attribute returns the name of the file uploaded in the specified Zoho Creator file upload field.

**Return Type:** TEXT

> **Note:**
> This attribute is applicable only to files uploaded using the **file upload** field in **Zoho Creator**.

## Syntax

```
<variable> = <field_link_name>.actualname;
```

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<field_link_name>` | TEXT | The link name of the file upload field. |


## Example

Fetch the name of the file uploaded in a file upload field named `fileUpload`.

```
file_name = fileUpload.actualname;
```
