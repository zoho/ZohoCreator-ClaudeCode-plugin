# Update Document

Updates a Zoho Sign document. Supports inserting files and adding recipients. This task can only be performed on documents in **draft** status.

## Syntax

```
<response> = zoho.sign.updateDocument(<document_id>, <values_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sign with updated document details. |
| `<document_id>` | NUMBER | ID of the document to update. |
| `<values_map>` | KEY-VALUE | Updated values for the document. |
| `<connection>` | TEXT | Zoho Sign connection name. |

## Example 1: Insert a file into a document

```deluge
pdf_file = invokeurl[url: "https://example.com/sample.pdf" type: GET];

response = zoho.sign.updateDocument(10696000000040001, {"file": pdf_file}, "sign_oauth_connection");
```

## Example 2: Add recipients to a document

```deluge
response = zoho.sign.updateDocument(10696000000039013, {"data": {"requests": {"actions": [{"recipient_name": "Hailee", "recipient_email": "hailee@zylker.com", "action_type": "VIEW"}, {"recipient_name": "Kate", "recipient_email": "kate@zylker.com", "action_type": "SIGN"}]}}}, "sign_oauth_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "requests": {
    "request_status": "draft",
    "request_name": "NDA Agreement",
    "document_ids": [
      {
        "document_name": "sample.pdf",
        "document_order": "0",
        "total_pages": 2,
        "document_id": "10696000000038002"
      }
    ],
    "actions": [
      {
        "action_type": "VIEW",
        "recipient_email": "hailee@zylker.com",
        "recipient_name": "Hailee",
        "action_status": "NOACTION"
      }
    ]
  },
  "message": "Document has been updated",
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Incorrect or inaccessible document ID | `4003` | Access to view the document is denied. |
| Document already sent for signing | `2005` | Unable to upload the document. |
