# Get Groups for User

Retrieves all groups associated with a specific user in a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Groups.READ`

## Syntax

```
<variable> = zoho.directory.getUserGroups(<orgID>, <userID>, <page>, <perPage>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user whose groups are to be fetched. |
| `<page>` | NUMBER | Page number to fetch records from. |
| `<perPage>` | NUMBER | Maximum number of records per page (1–200). |
| `<connectionName>` | TEXT | Zoho Directory connection name. |

## Example

```deluge
response = zoho.directory.getUserGroups(720000001, 151000000001, "1", "200", "zoho_directory_connection");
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
      "group_name": "Zoho Team",
      "group_type": 0,
      "group_description": ""
    },
    {
      "group_id": "720000001",
      "group_name": "Knowledge Base",
      "group_type": 0,
      "group_description": ""
    }
  ]
}
```
