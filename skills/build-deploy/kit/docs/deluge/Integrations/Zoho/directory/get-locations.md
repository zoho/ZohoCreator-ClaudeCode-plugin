# Get Locations

Retrieves all locations associated with a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Orgs.READ`

## Syntax

```
<variable> = zoho.directory.getLocations(<orgID>, <page>, <perPage>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<page>` | NUMBER | Page number to fetch records from. |
| `<perPage>` | NUMBER | Maximum number of records per page (1–200). |
| `<connectionName>` | TEXT | Zoho Directory connection name. |

## Example

```deluge
response = zoho.directory.getLocations(720000001, 1, 200, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "has_more": false,
  "resource_name": "locations",
  "locations": [
    {
      "location_id": "Chennai",
      "location_name": "Chennai",
      "street_address": "100 Anna Salai",
      "city": "Chennai",
      "state": "Tamil Nadu",
      "country": "in",
      "postal_code": "600001",
      "timezone": "Asia/Kolkata",
      "is_primary": true
    }
  ]
}
```
