# Get Field IDs

Retrieves the IDs of all field types available in your Zoho Sign account. Use these IDs when adding fields to documents via the `submitRequest` task.

## Syntax

```
<response> = zoho.sign.getFieldIds(<connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sign with field type details. |
| `<connection>` | TEXT | Zoho Sign connection name. Not applicable in Zoho Creator; mandatory in Zoho Cliq. |

## Example

```deluge
response = zoho.sign.getFieldIds("sign_oauth_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "field_types": [
    {
      "field_type_id": "10696000000000043",
      "field_category": "checkbox",
      "is_mandatory": false,
      "field_type_name": "Checkbox"
    },
    {
      "field_type_id": "10696000000000047",
      "field_category": "image",
      "is_mandatory": true,
      "field_type_name": "Signature"
    },
    {
      "field_type_id": "10696000000000057",
      "field_category": "datefield",
      "is_mandatory": true,
      "field_type_name": "Date"
    }
  ],
  "message": "Field types retrieved successfully",
  "status": "success"
}
```
