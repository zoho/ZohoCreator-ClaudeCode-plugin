# Get User

Retrieves a user by their ID within a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Users.READ`

## Syntax

```
<variable> = zoho.directory.getUser(<orgID>, <userID>, <queryParams>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user to fetch. |
| `<queryParams>` | KEY-VALUE | Query parameters. Pass `{}` to skip. See supported keys below. |
| `<connectionName>` | TEXT | Zoho Directory connection name. |

## queryParams Keys

| Key | Type | Description |
|-----|------|-------------|
| `include` | LIST | Additional user data to include. Supported values: `"address"`, `"custom_fields"`, `"emails"`, `"user.location"`, `"user.extendedinfo"`, `"user.departmentinfo"`. |

## Example 1: Fetch a user

```deluge
response = zoho.directory.getUser(720000001, 151000000001, {}, "zoho_directory_connection");
```

## Example 2: Fetch a user with additional details

```deluge
response = zoho.directory.getUser(720000001, 151000000001, {"include": ["address", "custom_fields", "emails", "user.location", "user.extendedinfo"]}, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "resource_name": "users",
  "users": {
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
    "designation_id": "480000001",
    "emails": [
      {
        "email_id": "john@zylker.com",
        "is_primary": true,
        "is_verified": true
      }
    ]
  }
}
```
