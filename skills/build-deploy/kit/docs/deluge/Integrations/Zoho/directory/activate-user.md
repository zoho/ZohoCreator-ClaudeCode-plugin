# Activate User

Activates a user by their ID in a Zoho Directory organization. Activating a user restores their access to their account and all linked applications. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Users.UPDATE`

## Syntax

```
<variable> = zoho.directory.activateUser(<orgID>, <userID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user to activate. |
| `<connection>` | TEXT | Zoho Directory connection name. |

## Example

```deluge
response = zoho.directory.activateUser(720000001, 151000000001, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "resource_name": "activate",
  "message": "User has been activated successfully!"
}
```
