# Remove User from a Group

Removes a user from a specified group in a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Groups.DELETE`

## Syntax

```
<variable> = zoho.directory.removeUserFromGroup(<orgID>, <groupID>, <userID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<groupID>` | NUMBER | ID of the group to remove the user from. |
| `<userID>` | NUMBER | ID of the user to remove. |
| `<connection>` | TEXT | Zoho Directory connection name. |

## Example

```deluge
response = zoho.directory.removeUserFromGroup(720000001, 680000001, 151000000001, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 204,
  "resource_name": "members",
  "message": "Group has been unassigned successfully."
}
```
