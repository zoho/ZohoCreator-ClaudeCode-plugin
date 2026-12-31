# Get Designations

Retrieves all designations from a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Orgs.READ`

## Syntax

```
<variable> = zoho.directory.getDesignations(<orgID>, <page>, <perPage>, <connectionName>);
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
response = zoho.directory.getDesignations(720000001, "1", "200", "zoho_directory_connection");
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
    },
    {
      "designation_id": "710000001",
      "designation_name": "Senior Engineer",
      "created_time": 1600000000
    }
  ]
}
```
