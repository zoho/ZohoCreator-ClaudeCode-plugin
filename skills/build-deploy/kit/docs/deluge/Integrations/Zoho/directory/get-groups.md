# Get Groups

Retrieves all groups within a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Groups.READ`

## Syntax

```
<variable> = zoho.directory.getGroups(<orgID>, <page>, <per_page>, <queryParams>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<page>` | NUMBER | Page number to fetch records from. |
| `<per_page>` | NUMBER | Maximum number of records per page (1–200). |
| `<queryParams>` | KEY-VALUE | Query parameters. Pass `{}` to skip. See supported keys below. |
| `<connectionName>` | TEXT | Zoho Directory connection name. |

## queryParams Keys

| Key | Type | Description |
|-----|------|-------------|
| `include` | LIST | Additional data to include in the response. Supported value: `"emails"`. |

## Example 1: Fetch all groups

```deluge
response = zoho.directory.getGroups(720000001, "1", "200", {}, "zoho_directory_connection");
```

## Example 2: Fetch groups with email addresses

```deluge
response = zoho.directory.getGroups(720000001, "1", "200", {"include": ["emails"]}, "zoho_directory_connection");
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
      "group_description": "Dev team"
    },
    {
      "group_id": "710000001",
      "group_name": "IT Admins",
      "group_type": 0,
      "group_description": "IT administration group"
    }
  ]
}
```
