# Get Template by ID

Retrieves details of a Zoho Sign template using its template ID.

## Syntax

```
<response> = zoho.sign.getTemplateById(<template_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sign with template details and field information. |
| `<template_id>` | NUMBER | ID of the template. Obtain from the template URL: `https://sign.zoho.com/zs#/template/viewer/<template_id>`. |
| `<connection>` | TEXT | Zoho Sign connection name. Not applicable in Zoho Creator; mandatory in Zoho Cliq. |

## Example

```deluge
response = zoho.sign.getTemplateById(32076000000002011, "sign_oauth_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "templates": [
    {
      "owner_email": "tom@zylker.com",
      "template_name": "NDA Template",
      "template_id": "32076000000002011",
      "expiration_days": 15,
      "is_sequential": false,
      "document_ids": [
        {
          "document_name": "sample.pdf",
          "document_order": "0",
          "total_pages": 2,
          "document_id": "32076000000002001"
        }
      ],
      "actions": [
        {
          "role": "Signer",
          "action_type": "SIGN",
          "signing_order": 1
        }
      ]
    }
  ],
  "message": "Template retrieved successfully",
  "status": "success"
}
```
