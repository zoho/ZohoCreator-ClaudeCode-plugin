# Deactivate User

Deactivates a user by their ID in a Zoho Directory organization. Deactivating a user unassigns and disables them from all associated applications. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Users.DELETE`

## Syntax

```
<variable> = zoho.directory.deactivateUser(<orgID>, <userID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user to deactivate. |
| `<connection>` | TEXT | Zoho Directory connection name. |

## Example

```deluge
response = zoho.directory.deactivateUser(720000001, 151000000001, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 204,
  "resource_name": "activate",
  "message": "User has been deactivated successfully!"
}
```
