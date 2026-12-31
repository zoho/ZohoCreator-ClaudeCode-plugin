# Get Departments

Retrieves all departments from a Zoho One organization. Supports including additional data such as department email addresses. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Groups.READ`

## Syntax

```
<variable> = zoho.one.getDepartments(<orgID>, <page>, <perPage>, <queryParams>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho One. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<page>` | NUMBER | Page number to fetch. |
| `<perPage>` | NUMBER | Number of records per page (1–200). |
| `<queryParams>` | KEY-VALUE | Additional query parameters. Pass `Map()` if not used. See keys below. |
| `<connection>` | TEXT | Zoho One connection name. |

## queryParams Keys

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `include` | LIST | No | Additional data to include. Supported value: `"emails"`. |

## Example 1

```deluge
response = zoho.one.getDepartments(720000001, "1", "200", Map(), "zoho_one_connection");
```

## Example 2

```deluge
queryParams = {"include": ["emails"]};
response = zoho.one.getDepartments(720000001, "1", "200", queryParams, "zoho_one_connection");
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
      "created_by": "790000001",
      "group_description": "Engineering department",
      "department_head": "790000001",
      "emails": [
        {
          "email_id": "engineering@zylker.com",
          "is_primary": true,
          "is_alias": false,
          "is_verified": true
        }
      ]
    }
  ]
}
```
