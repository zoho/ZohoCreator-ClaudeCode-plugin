# Generate Fillable Link

Merges a Zoho Writer document with data and generates prefilled fillable links for data collection.

## Syntax

```
<variable> = zoho.writer.generateFillableLink(<document_id>, <merge_detail>, <optional_settings>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer, including fillable links and merge status per record. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<merge_detail>` | KEY-VALUE | Input data for the merge. |
| `<optional_settings>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.generateFillableLink("rrxzk387b5db17dd343f5335cd440", {"merge_data": {"data": [{"InvoiceNo": "10001", "InvoiceDate": "27 May 2024", "InvoiceAmount": "$300"}]}}, {"test_mode": false}, "writer_oauth_connection");
```

## Response

Success:
```json
{
  "merge_report_data_url": "https://writer.zoho.com/writer/api/v1/merge/job/<jobId>/data",
  "merge_report_url": "https://writer.zoho.com/writer/v1/mailmerge/job/<jobId>",
  "records": [
    {
      "data": {
        "InvoiceNo": "10001",
        "InvoiceDate": "27 May 2024",
        "InvoiceAmount": "$300"
      },
      "fillable_link": "https://writer.zoho.com/writer/open/ponazfea04477109f4681a831e7177d96bc40/fill",
      "status": "inprogress"
    }
  ],
  "status": "inprogress"
}
```
