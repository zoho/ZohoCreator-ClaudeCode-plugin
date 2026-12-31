# Activate User

Activates a user in a Zoho One organization, restoring their access to all associated applications. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoOne.Users.UPDATE`

## Syntax

```
<variable> = zoho.one.activateUser(<orgID>, <userID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho One. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<userID>` | NUMBER | ID of the user to activate. |
| `<connection>` | TEXT | Zoho One connection name. |

## Example

```deluge
response = zoho.one.activateUser(720000001, 151000000001, "zoho_one_connection");
```

## Response

Success:
```json
{
  "status_code": 200,
  "activate": [
    {
      "href": "https://one.zoho.com/api/v1/orgs/720000001/users/151000000001/activate"
    }
  ],
  "resource_name": "activate",
  "message": "User has been activated successfully!"
}
```
