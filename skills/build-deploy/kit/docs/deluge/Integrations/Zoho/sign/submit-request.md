# Submit Request

Inserts fields into a Zoho Sign document and sends it to specified recipients for signing.

## Syntax

```
<response> = zoho.sign.submitRequest(<request_id>, <params>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sign with document and recipient details. |
| `<request_id>` | NUMBER | Request ID of the document. Obtain from the Zoho Sign request URL: `https://sign.zoho.com/zs#/request/new/<request_id>`. |
| `<params>` | KEY-VALUE | Document, field, and recipient details. |
| `<connection>` | TEXT | Zoho Sign connection name. Not applicable in Zoho Creator; mandatory in Zoho Cliq. |

## Example

```deluge
response = zoho.sign.submitRequest(10696000000010248, {"data": {"requests": {"request_name": "Agreement", "actions": [{"recipient_name": "Shawn", "recipient_email": "shawn@zylker.com", "action_type": "SIGN", "signing_order": "0", "fields": [{"x_coord": "402", "field_type_id": "10696000000000047", "abs_height": "20", "field_category": "image", "field_label": "Signature", "is_mandatory": "true", "page_no": "0", "document_id": "10696000000010242", "field_name": "Signature", "field_type_name": "Signature"}]}]}}}, "sign_oauth_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "requests": {
    "request_status": "inprogress",
    "request_name": "Agreement",
    "request_id": "10696000000010248",
    "owner_email": "shawn@zylker.com",
    "actions": [
      {
        "action_type": "SIGN",
        "recipient_email": "shawn@zylker.com",
        "recipient_name": "Shawn",
        "action_status": "NOACTION",
        "signing_order": 1
      }
    ]
  },
  "message": "Document has been submitted and sent for signature",
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Incorrect or inaccessible document | `4003` | Access to view the document is denied. |
