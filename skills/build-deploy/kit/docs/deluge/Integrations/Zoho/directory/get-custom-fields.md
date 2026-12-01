# Get Custom Fields

Retrieves all custom fields defined in a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Orgs.READ`

## Syntax

```
<variable> = zoho.directory.getCustomFields(<orgID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<connection>` | TEXT | Zoho Directory connection name. |

## Example

```deluge
response = zoho.directory.getCustomFields(720000001, "zoho_directory_connection");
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
      "field_id": "790000000001",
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
