# Merge and Invoke

Merges a Zoho Writer document with data and invokes a custom function for additional processing on the merged document. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.mergeAndInvoke(<document_id>, <merge_detail>, <optional_settings>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer, including merged document details and merge status. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<merge_detail>` | KEY-VALUE | Input data for the merge. |
| `<optional_settings>` | KEY-VALUE | Output and test parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.mergeAndInvoke("rrxzk387b5db17dd343f5335cd440", {"merge_data": {"data": [{"Name": "Ms. Amelia", "Score": "A", "Remark": "Good"}]}}, {"test_mode": "true"}, "writer_oauth_connection");
```

## Response

Success:
```json
{
  "merge_report_data_url": "https://writer.zoho.com/writer/api/v1/merge/job/ba9cb8b6d826e05e26fd03c391dc4baa67/data",
  "merge_report_url": "https://writer.zoho.com/writer/v1/mailmerge/job/ba9cb8b6d826e05e26fd03c391dc4baa67",
  "records": [
    {
      "download_link": "{url}",
      "status": "inprogress"
    }
  ],
  "status": "inprogress"
}
```
