# Add or Update Description

Adds or updates the description of a Zoho Writer document. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.documents.setDescription(<document_id>, <description>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<description>` | TEXT | Description text to add or update. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.documents.setDescription("rrxzk387b5db17dd343f5335cd440", "Online Word Processor", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "result": "success",
  "description": "Online Word Processor",
  "message": "Document description has been updated successfully."
}
```
