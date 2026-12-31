# Lock or Unlock Documents

Locks or unlocks a Zoho Writer document. Locking prevents others from editing. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.documents.lock(<document_id>, <enableLock>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<enableLock>` | TEXT | Pass `"true"` to lock the document or `"false"` to unlock it. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.documents.lock("rrxzk387b5db17dd343f5335cd440", "true", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "result": "success",
  "locked_by": {
    "email_id": "shawn@zylker.com",
    "user_id": "4579020",
    "display_name": "Shawn"
  },
  "message": "Document lock operation has been completed successfully."
}
```
