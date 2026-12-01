# Get Merge Fields

Retrieves all merge fields inserted into a Zoho Writer document.

**Note:** It typically takes about a minute to index a document after creation or update. Executing this task before indexing completes may return incomplete results.

## Syntax

```
<variable> = zoho.writer.getMergeFields(<document_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer, including the list of merge fields. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.getMergeFields("rrxzk387b5db17dd343f5335cd440", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "fields": ["Start Time", "End Time", "Event Title", "Location", "Contact Email"],
  "rl_fields": []
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid document ID | `R2008` | Request URL not configured properly. Please check and try again. |
| Permission denied | `R5010` | Permission denied. You are not authorized to perform this operation. |
