# Merge and Send

Merges a Zoho Writer document with data and emails the merged result to specified recipients. Merge data can be provided as CSV or JSON. Merge fields in the document must match column headers (CSV) or keys (JSON) in the data source. After creating or updating a document, wait about a minute for indexing before merging.

> **Note:** Two versions are available. `zoho.writer.mergeAndSend` (v1) is supported in Zoho Creator. `zoho.writer.v2.mergeAndSend` (v2) is **not** supported in Zoho Creator.

---

## zoho.writer.mergeAndSend (v1)

Supported in Zoho Creator. **This task will be deprecated; use v2 for new integrations.**

### Syntax

```
<variable> = zoho.writer.mergeAndSend(<document_id>, <output_format>, <email_id>, <values_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<output_format>` | TEXT | Format of the merged document. Allowed values: `"inline"` (in email body), `"pdf"` (PDF attachment), `"docx"` (DOCX attachment). |
| `<email_id>` | TEXT | Recipient's email address. |
| `<values_map>` | KEY-VALUE | Merge data and email options. |
| `<connection>` | TEXT | Zoho Writer connection name. |

### Examples

#### Example 1: CSV file content

```deluge
csv_content = invokeurl
[
    url: "https://example.com/sample-data.csv"
    type: GET
];
response = zoho.writer.mergeAndSend("rrxzk387b5db17dd343f5335cd440", "inline", "shawn@zylker.com", {"subject": "Merge and Send", "merge_data_csv_content": csv_content}, "writer_oauth_connection");
```

#### Example 2: CSV URL

```deluge
response = zoho.writer.mergeAndSend("rrxzk387b5db17dd343f5335cd440", "inline", "shawn@zylker.com", {"subject": "Merge and Send", "merge_data_csv_url": "https://example.com/sample-data.csv"}, "writer_oauth_connection");
```

#### Example 3: JSON data

```deluge
response = zoho.writer.mergeAndSend("rrxzk387b5db17dd343f5335cd440", "inline", "shawn@zylker.com", {"subject": "Merge and Send", "merge_data": "{\"data\":[{\"Name\":\"Shawn\",\"Age\":\"20\"},{\"Name\":\"Kate\",\"Age\":\"29\"}]}"}, "writer_oauth_connection");
```

### Response

Success:
```json
{
  "merge_report_data_url": "https://writer.zoho.com/writer/api/v1/merge/job/<job_id>/data",
  "merge_report_url": "https://writer.zoho.com/writer/v1/mailmerge/job/<job_id>",
  "records": [
    {
      "Name": "Shawn",
      "status": "inprogress"
    }
  ]
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Empty merge data | `1837` | Merge data not found. Please try again with proper merge data. |
| Permission denied | `R5010` | Permission denied. You are not authorized to perform this operation. |
| Invalid email address | `R2000` | Invalid parameter values found. Please try again with supported values. |
| Improper document ID | `R2008` | Request URL not configured properly. Please check and try again. |

---

## zoho.writer.v2.mergeAndSend (v2)

Not applicable to Zoho Creator. Supports attachment output and customizable email options including CC, BCC, password protection, and third-party sign services.

### Syntax

```
<variable> = zoho.writer.v2.mergeAndSend(<document_id>, <merge_detail>, <output_settings>, <optional_settings>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<merge_detail>` | KEY-VALUE | Input data for the merge. Can be JSON, CSV file, or URL. |
| `<output_settings>` | KEY-VALUE | Email and output format parameters. |
| `<optional_settings>` | KEY-VALUE | Additional customization parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Writer connection name. |

### Examples

#### Example 1: Merge and send with JSON data and common attachments

```deluge
attachment1 = invokeurl[url: "https://example.com/download/publicdocument" type: GET];
attachment2 = invokeurl[url: "https://example.com/download/publicdocument" type: GET];

response = zoho.writer.v2.mergeAndSend("rrxzk387b5db17dd343f5335cd440", {"merge_data": {"data": [{"First_Name": "Amelia", "Email": "amelia@zylker.com", "Phone": "9876543210"}]}}, {"output_format": "pdf", "subject": "Invoice Details", "message": "Please find your invoice attached.", "recipient_email": "amelia@zylker.com"}, {"password": "Zylker@2024", "attachment_name": "InvoiceAttachment", "common_attachments": {attachment1, attachment2}}, "writer_connection");
```

#### Example 2: Generate and send offer letters via Zoho People

```deluge
records = zoho.people.getRecordByID("Candidate", "4150000012345678");

response = zoho.writer.v2.mergeAndSend("rrxzk387b5db17dd343f5335cd440", {"merge_data": {"data": [{"First_Name": records.get("First_Name"), "Posting_Title": records.get("Posting_Title"), "Date_of_Joining": records.get("Date_of_Joining"), "Id": "4150000012345678"}]}}, {"output_format": "pdf", "subject": "Your Offer Letter", "message": "Kindly read all the details properly.", "recipient_email": records.get("Email_ID")}, {"password": "Zylker@2024", "attachment_name": "OfferLetter"}, "writer_connection");
```

### Response

Success:
```json
{
  "merge_report_data_url": "https://writer.zoho.com/writer/api/v1/merge/job/<job_id>/data",
  "merge_report_url": "https://writer.zoho.com/writer/v1/mailmerge/job/<job_id>",
  "records": [
    {
      "First_Name": "Amelia",
      "download_link": "{url}",
      "status": "inprogress"
    }
  ]
}
```
