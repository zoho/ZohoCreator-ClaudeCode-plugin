# Get Departments

Retrieves all departments within a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Groups.READ`

## Syntax

```
<variable> = zoho.directory.getDepartments(<orgID>, <page>, <per_page>, <queryParams>, <connectionName>);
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

## Example 1: Fetch all departments

```deluge
response = zoho.directory.getDepartments(720000001, "1", "200", {}, "zoho_directory_connection");
```

## Example 2: Fetch departments with email addresses

```deluge
response = zoho.directory.getDepartments(720000001, "1", "200", {"include": ["emails"]}, "zoho_directory_connection");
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
      "group_id": "760000001",
      "group_name": "Engineering",
      "group_type": 1,
      "group_description": "Engineering department"
    }
  ]
}
```
