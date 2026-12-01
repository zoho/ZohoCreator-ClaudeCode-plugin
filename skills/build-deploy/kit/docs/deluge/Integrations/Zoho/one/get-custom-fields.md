# Get Custom Fields

Retrieves all custom fields from a Zoho One organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Orgs.READ`

## Syntax

```
<variable> = zoho.one.getCustomFields(<orgID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho One. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<connection>` | TEXT | Zoho One connection name. |

## Example

```deluge
response = zoho.one.getCustomFields(720000001, "zoho_one_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "has_more": false,
  "resource_name": "fields",
  "fields": [
    {
      "field_id": "790000001",
      "field_name": "Blood Group",
      "field_type": "number",
      "is_mandatory": false,
      "is_custom_field": true,
      "is_enabled": true,
      "user_editable": false
    }
  ]
}
```
