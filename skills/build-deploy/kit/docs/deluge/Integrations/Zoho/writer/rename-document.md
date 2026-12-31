# Rename Document

Renames a Zoho Writer document. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.documents.setName(<document_id>, <name>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<name>` | TEXT | New name for the document. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.documents.setName("rrxzk387b5db17dd343f5335cd440", "Q2 Sales Proposal", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "result": "success",
  "name": "Q2 Sales Proposal",
  "message": "Document has been renamed successfully."
}
```
