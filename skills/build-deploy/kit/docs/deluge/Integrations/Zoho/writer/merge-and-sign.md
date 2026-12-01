# Merge and Sign

Merges a Zoho Writer document with data and sends it to recipients for signature collection. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.mergeAndSign(<document_id>, <merge_detail>, <filename>, <signerList>, <option_settings>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer, including merge status and sign request details. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<merge_detail>` | KEY-VALUE | Input data for the merge. |
| `<filename>` | TEXT | Name for the signed document. |
| `<signerList>` | LIST | Recipients for signature. Each entry is a KEY-VALUE with recipient details. |
| `<option_settings>` | KEY-VALUE | Additional settings. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
attachment = invokeurl[url: "https://example.com/download/publicdocument" type: GET];

response = zoho.writer.mergeAndSign("rrxzk387b5db17dd343f5335cd440", {"merge_data": {"data": [{"InvoiceNo": "10001", "InvoiceDate": "27 May 2024", "InvoiceAmount": "$300"}]}}, "Invoice Agreement", [{"recipient_1": "john@zylker.com", "action_type": "approve", "language": "en"}, {"recipient_2": "amelia@zylker.com", "action_type": "sign", "language": "en"}], {"sign_in_order": "true", "message": "Please review and sign the document", "set_expire": "30", "reminder_period": "7", "common_attachments": attachment, "test_mode": "true"}, "writer_oauth_connection");
```

## Response

Success:
```json
{
  "merge_report_data_url": "http://writer.zoho.com/writer/api/v1/merge/job/po5uobda049e029d44b/data",
  "merge_report_url": "http://writer.zoho.com/writer/v1/mailmerge/job/po5uobda049e029d44b",
  "records": [
    {
      "InvoiceNo": "10001",
      "download_link": "{url}",
      "sign_request_id": "10696XXXXXXX43001",
      "status": "inprogress"
    }
  ]
}
```
