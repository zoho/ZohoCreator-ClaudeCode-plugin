# Get Documents

Retrieves a list of documents from Zoho Writer based on specified parameters.

**Note:** It typically takes about a minute to index a document after creation or update. Executing this task before indexing completes may return incomplete results.

## Syntax

```
<variable> = zoho.writer.getDocuments(<category>, <offset>, <limit>, <sort_by>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<category>` | TEXT | Filter documents by ownership. Allowed values: `"all"`, `"shared_to_me"`, `"owned_by_me"`. |
| `<offset>` | NUMBER | Start index for pagination. Starts from `0`. |
| `<limit>` | NUMBER | Number of documents to fetch. Maximum is `100`. |
| `<sort_by>` | TEXT | Sort order. Allowed values: `"created_time"`, `"modified_time"`, `"lastopened_time"`. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.getDocuments("all", 0, 5, "created_time", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "offset": 0,
  "total_count": 10,
  "limit": 5,
  "documents": [
    {
      "document_id": "rrxzk387b5db17dd343f5335cd440",
      "document_name": "Integration tasks list",
      "type": "document",
      "role": "OWNER",
      "created_by": "Shawn",
      "created_time": "2024-05-01T10:07:11Z",
      "modified_time": "2024-05-01T10:08:25Z",
      "open_url": "https://writer.zoho.com/writer/open/rrxzk387b5db17dd343f5335cd440",
      "status": "active"
    }
  ]
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| `limit` exceeds 100 | `R3033` | The limit you've given exceeds the maximum allowed limit of 100 documents. |
