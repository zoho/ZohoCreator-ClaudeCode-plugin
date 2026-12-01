# Get Document by ID

Retrieves details of a Zoho Sign document using its request ID.

## Syntax

```
<response> = zoho.sign.getDocumentById(<request_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sign with document details. |
| `<request_id>` | NUMBER | Request ID of the document. Obtain from the Zoho Sign request URL: `https://sign.zoho.com/zs#/request/new/<request_id>`. |
| `<connection>` | TEXT | Zoho Sign connection name. |

## Example

```deluge
response = zoho.sign.getDocumentById(10696000000014007, "sign_oauth_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "requests": {
    "request_status": "completed",
    "request_name": "NDA Agreement",
    "request_id": "10696000000014007",
    "owner_email": "shawn@zylker.com",
    "document_ids": [
      {
        "document_name": "sample.pdf",
        "document_size": 2953,
        "total_pages": 2,
        "document_id": "10696000000014001"
      }
    ],
    "actions": [
      {
        "action_type": "SIGN",
        "recipient_email": "shawn@zylker.com",
        "recipient_name": "Shawn",
        "action_status": "SIGNED"
      }
    ],
    "sign_percentage": 100
  },
  "message": "Document has been retrieved",
  "status": "success"
}
```
