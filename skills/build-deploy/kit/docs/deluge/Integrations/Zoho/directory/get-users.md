# Get Users

Retrieves all users within a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Users.READ`

## Syntax

```
<variable> = zoho.directory.getUsers(<orgID>, <page>, <perPage>, <queryParams>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<page>` | NUMBER | Page number to fetch records from. |
| `<perPage>` | NUMBER | Maximum number of records per page (1–200). |
| `<queryParams>` | KEY-VALUE | Query parameters. Pass `{}` to skip. See supported keys below. |
| `<connectionName>` | TEXT | Zoho Directory connection name. |

## queryParams Keys

**Filters:**

| Key | Type | Description |
|-----|------|-------------|
| `filter_user_state` | TEXT | Filter by user state. Allowed values: `"not_invited"`, `"not_joined"`. |
| `filter_status` | TEXT | Filter by status. Allowed values: `"active"`, `"inactive"`. |
| `filter_user_type` | TEXT | Filter by user type. Allowed values: `"confirmed"`, `"pending"`, `"external"`. |

**Includes:**

| Key | Type | Description |
|-----|------|-------------|
| `include` | LIST | Additional user data to include. Supported values: `"address"`, `"custom_fields"`, `"emails"`, `"user.location"`, `"user.extendedinfo"`, `"user.departmentinfo"`. |

## Example 1: Fetch all users

```deluge
response = zoho.directory.getUsers(720000001, "1", "200", {}, "zoho_directory_connection");
```

## Example 2: Fetch confirmed users with additional details

```deluge
response = zoho.directory.getUsers(720000001, "1", "200", {"filters": {"filter_user_type": "confirmed"}, "include": ["address", "emails", "user.extendedinfo"]}, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "resource_name": "users",
  "users": [
    {
      "user_id": "151000000001",
      "first_name": "John",
      "last_name": "Smith",
      "display_name": "John Smith",
      "employee_id": "EMP001",
      "gender": "M",
      "language_code": "en-us",
      "timezone": "Asia/Kolkata",
      "is_active": true,
      "is_admin": false,
      "user_type": "confirmed",
      "emails": [
        {
          "email_id": "john@zylker.com",
          "is_primary": true,
          "is_verified": true
        }
      ]
    }
  ]
}
```
