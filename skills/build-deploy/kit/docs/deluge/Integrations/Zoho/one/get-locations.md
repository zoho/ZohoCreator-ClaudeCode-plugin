# Get Locations

Retrieves all locations from a Zoho One organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Orgs.READ`

## Syntax

```
<variable> = zoho.one.getLocations(<orgID>, <page>, <perPage>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho One. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<page>` | NUMBER | Page number to fetch. |
| `<perPage>` | NUMBER | Number of records per page (1–200). |
| `<connection>` | TEXT | Zoho One connection name. |

## Example

```deluge
response = zoho.one.getLocations(720000001, "1", "200", "zoho_one_connection");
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
      "location_id": "C000001",
      "location_name": "Chennai",
      "street_address": "100 Mount Road",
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
