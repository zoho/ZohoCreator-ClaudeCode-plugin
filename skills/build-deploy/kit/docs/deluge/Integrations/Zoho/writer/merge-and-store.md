# Merge and Store

Merges a Zoho Writer document with data and stores the result in a Zoho WorkDrive folder. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.v2.mergeAndStore(<document_id>, <merge_detail>, <output_settings>, <optional_settings>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer, including merged document details and status. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<merge_detail>` | KEY-VALUE | Input data for the merge. |
| `<output_settings>` | KEY-VALUE | Output configuration including document name and storage folder. |
| `<optional_settings>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.v2.mergeAndStore("rrxzk387b5db17dd343f5335cd440", {"merge_data": {"data": [{"Name": "Ms. Amelia", "Score": "A", "Remark": "Good"}]}}, {"doc_name": "Student Grade Report", "folder_id": "bsa6360a78f53f564dfa9b4a1e79", "output_format": "pdf", "overwrite_existing_file": "true"}, {"test_mode": "true"}, "writer_oauth_connection");
```

## Response

Success:
```json
{
  "merge_report_data_url": "<url>",
  "merge_report_url": "<url>",
  "records": [
    {
      "download_link": "<attachment download url>",
      "document_id": "<merged doc id>",
      "document_url": "<merged doc open url>",
      "status": "inprogress"
    }
  ],
  "status": "inprogress"
}
```
