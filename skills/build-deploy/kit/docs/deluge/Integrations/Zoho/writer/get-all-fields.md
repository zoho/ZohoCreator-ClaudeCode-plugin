# Get All Fields

Retrieves all fields (merge and sign) inserted into a Zoho Writer document. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.writer.getAllFields(<document_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer, including merge and sign fields. |
| `<document_id>` | TEXT | ID of the document. Obtain from the document URL: `https://writer.zoho.com/writer/open/<document_id>`. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
response = zoho.writer.getAllFields("rrxzk387b5db17dd343f5335cd440", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "merge": [
    {"id": "Name", "display_name": "Name", "type": "text"},
    {"id": "Email", "display_name": "Email", "type": "email"},
    {"id": "Products", "display_name": "Products", "type": "related_list",
      "fields": [
        {"id": "Products.Products_name", "display_name": "Products Name", "type": "text"},
        {"id": "Products.Products_code", "display_name": "Products Code", "type": "number"}
      ]
    }
  ],
  "sign": {
    "Recipient1": {
      "job_title": "",
      "Agree_term_and_conditions": ""
    },
    "Recipient2": {
      "company_name": "",
      "Address": ""
    }
  }
}
```
