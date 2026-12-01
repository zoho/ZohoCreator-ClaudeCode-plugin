# Get Groups for User

Retrieves all groups associated with a specific user in a Zoho One organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Groups.READ`

## Syntax

```
<variable> = zoho.one.getUserGroups(<orgID>, <userID>, <page>, <perPage>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho One. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user. |
| `<page>` | NUMBER | Page number to fetch. |
| `<perPage>` | NUMBER | Number of records per page (1–200). |
| `<connection>` | TEXT | Zoho One connection name. |

## Example

```deluge
response = zoho.one.getUserGroups(720000001, 151000000001, "1", "200", "zoho_one_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "has_more": false,
  "resource_name": "groups",
  "groups": [
    {
      "group_id": "700000001",
      "group_name": "Engineering",
      "group_type": 0,
      "created_by": "790000001",
      "group_description": ""
    }
  ]
}
```
