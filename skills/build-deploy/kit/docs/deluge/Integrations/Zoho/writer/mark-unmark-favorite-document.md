# Mark or Unmark Favorite Document

Marks or unmarks a Zoho Writer document as a favorite. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.documents.favorite(<document_id>, <operation_type>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<operation_type>` | BOOLEAN | Pass `true` to mark as favorite or `false` to remove from favorites. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.documents.favorite("rrxzk387b5db17dd343f5335cd440", true, "writer_oauth_connection");
```

## Response

Success:
```json
{
  "result": "success",
  "modified_by": {
    "email_id": "amelia@zylker.com",
    "user_id": "1308724",
    "display_name": "Amelia"
  },
  "is_favourite": true,
  "message": "The document has been added to your favourites."
}
```
