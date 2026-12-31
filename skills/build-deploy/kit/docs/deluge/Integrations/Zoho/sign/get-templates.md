# Get Templates

Retrieves a list of all templates available in your Zoho Sign account.

## Syntax

```
<response> = zoho.sign.getTemplates(<query_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sign with template list and pagination details. |
| `<query_value>` | KEY-VALUE | Query parameters to filter results. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Sign connection name. Not applicable in Zoho Creator; mandatory in Zoho Cliq. |

## Example

```deluge
response = zoho.sign.getTemplates({}, "sign_oauth_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "templates": [
    {
      "owner_email": "shawn@zylker.com",
      "template_name": "NDA Template",
      "template_id": "10696000000010001",
      "expiration_days": 15,
      "is_sequential": true,
      "document_ids": [
        {
          "document_name": "sample.pdf",
          "document_order": "0",
          "total_pages": 1,
          "document_id": "10696000000010002"
        }
      ],
      "actions": [
        {
          "role": "Role 1",
          "action_type": "SIGN",
          "recipient_email": "hailee@zylker.com",
          "signing_order": 1
        }
      ]
    }
  ],
  "page_context": {
    "total_count": 1,
    "has_more_rows": false,
    "start_index": 1,
    "row_count": 1
  },
  "message": "Template list retrieved successfully",
  "status": "success"
}
```
