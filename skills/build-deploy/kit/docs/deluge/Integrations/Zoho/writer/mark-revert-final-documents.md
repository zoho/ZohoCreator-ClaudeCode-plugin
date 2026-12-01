# Mark or Revert Final Documents

Marks a Zoho Writer document as final (disabling editing) or reverts it from final (re-enabling editing). Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.documents.MarkAsFinal(<document_id>, <markAsFinal>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<markAsFinal>` | BOOLEAN | Pass `true` to mark as final or `false` to revert. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.documents.MarkAsFinal("rrxzk387b5db17dd343f5335cd440", true, "writer_oauth_connection");
```

## Response

Success:
```json
{
  "result": "success",
  "message": "The document has been marked as final."
}
```
