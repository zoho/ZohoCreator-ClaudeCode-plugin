# Get User

Retrieves a user by their ID from a Zoho One organization. Supports including additional data such as address, emails, custom fields, location, and extended info. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Users.READ`

## Syntax

```
<variable> = zoho.one.getUser(<orgID>, <userID>, <queryParams>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho One. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user to retrieve. |
| `<queryParams>` | KEY-VALUE | Additional query parameters. Pass `Map()` if not used. See keys below. |
| `<connection>` | TEXT | Zoho One connection name. |

## queryParams Keys

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `include` | LIST | No | Additional data to include. Supported values: `"address"`, `"custom_fields"`, `"emails"`, `"user.location"`, `"user.extendedinfo"`, `"user.departmentinfo"`. |

## Example 1

```deluge
response = zoho.one.getUser(720000001, 151000000001, Map(), "zoho_one_connection");
```

## Example 2

```deluge
queryParams = {"include": ["address", "custom_fields", "emails", "user.location", "user.extendedinfo"]};
response = zoho.one.getUser(720000001, 151000000001, queryParams, "zoho_one_connection");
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
    "gender": "M",
    "is_active": true,
    "is_admin": false,
    "language_code": "en-us",
    "timezone": "Asia/Kolkata",
    "country_code": "in",
    "emails": [
      {
        "email_id": "john@zylker.com",
        "is_primary": true,
        "is_verified": true
      }
    ],
    "address": [
      {
        "street_address": "100 Mount Road",
        "city": "Chennai",
        "state": "Tamil Nadu",
        "country": "in",
        "postal_code": "600001"
      }
    ]
  }
}
```
