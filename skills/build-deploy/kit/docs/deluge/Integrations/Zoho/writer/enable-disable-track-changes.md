# Enable or Disable Track Changes

Enables or disables Track Changes for a Zoho Writer document. Not applicable to Zoho Creator.

**Note:** If the document owner or co-owner enables Track Changes, it applies to all users. If a collaborator enables it, it applies only to that collaborator.

## Syntax

```
<variable> = zoho.writer.documents.trackchanges(<document_id>, <enableTC>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<enableTC>` | TEXT | Pass `"enable"` to enable Track Changes or `"disable"` to disable it. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.documents.trackchanges("rrxzk387b5db17dd343f5335cd440", "enable", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "result": "success",
  "message": "Track changes enabled successfully."
}
```
