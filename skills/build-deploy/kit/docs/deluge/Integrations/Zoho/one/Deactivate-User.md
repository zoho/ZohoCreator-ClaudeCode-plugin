# Deactivate User

Deactivates a user in a Zoho One organization, disabling their access to all associated applications. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Users.DELETE`

## Syntax

```
<variable> = zoho.one.deactivateUser(<orgID>, <userID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho One. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user to deactivate. |
| `<connection>` | TEXT | Zoho One connection name. |

## Example

```deluge
response = zoho.one.deactivateUser(720000001, 151000000001, "zoho_one_connection");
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
