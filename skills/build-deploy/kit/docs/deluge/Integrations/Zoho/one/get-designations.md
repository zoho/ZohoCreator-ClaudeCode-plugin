# Get Designations

Retrieves all designations from a Zoho One organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Orgs.READ`

## Syntax

```
<variable> = zoho.one.getDesignations(<orgID>, <page>, <perPage>, <connection>);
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
response = zoho.one.getDesignations(720000001, "1", "200", "zoho_one_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "has_more": false,
  "resource_name": "designations",
  "designations": [
    {
      "designation_id": "960000001",
      "designation_name": "Manager",
      "created_time": 1700000000
    }
  ]
}
```
