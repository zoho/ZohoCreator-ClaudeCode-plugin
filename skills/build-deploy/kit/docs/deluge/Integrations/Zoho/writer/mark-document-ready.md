# Mark Document as Ready

Marks a Zoho Writer document as ready (complete). Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.documents.markAsReady(<document_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.documents.markAsReady("rrxzk387b5db17dd343f5335cd440", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "modified_by": {
    "email_id": "amelia@zylker.com",
    "user_id": "456215787",
    "display_name": "Amelia"
  },
  "state": "active",
  "message": "Document marked as complete successfully"
}
```
