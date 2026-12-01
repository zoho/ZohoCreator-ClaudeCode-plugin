# Get Users

Retrieves users from a Zoho One organization. Supports filtering by status, type, and state, and includes additional user data such as address, emails, and custom fields. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Users.READ`

## Syntax

```
<variable> = zoho.one.getUsers(<orgID>, <page>, <perPage>, <queryParams>, <connection>);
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
| `include` | LIST | No | Additional data to include. Supported values: `"address"`, `"custom_fields"`, `"emails"`, `"user.location"`, `"user.extendedinfo"`, `"user.departmentinfo"`. |
| `filters` | KEY-VALUE | No | Filter users. Supported keys: `filter_user_state` (`"not_invited"`, `"not_joined"`), `filter_status` (`"active"`, `"inactive"`), `filter_user_type` (`"confirmed"`, `"pending"`, `"external"`). |

## Example 1

```deluge
response = zoho.one.getUsers(720000001, "1", "200", Map(), "zoho_one_connection");
```

## Example 2

```deluge
queryParams = {"include": ["address", "custom_fields", "emails", "user.location", "user.extendedinfo"], "filters": {"filter_user_type": "confirmed"}};
response = zoho.one.getUsers(720000001, "1", "200", queryParams, "zoho_one_connection");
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
      "gender": "M",
      "is_active": true,
      "is_admin": false,
      "language_code": "en-us",
      "timezone": "Asia/Kolkata",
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
