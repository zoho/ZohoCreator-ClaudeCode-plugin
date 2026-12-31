# Add User to a Group

Adds a user to a specified group in a Zoho Directory organization. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoDirectory.Groups.CREATE`, `ZohoDirectory.Groups.UPDATE`

## Syntax

```
<variable> = zoho.directory.addUserToGroup(<orgID>, <groupID>, <userData>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Directory. |
| `<orgID>` | NUMBER | ID of the organization. |
| `<groupID>` | NUMBER | ID of the group to add the user to. |
| `<userData>` | KEY-VALUE | User details. See keys below. |
| `<connection>` | TEXT | Zoho Directory connection name. |

## userData Keys

| Key | Type | Mandatory | Description |
|-----|------|----------|-------------|
| `user_id` | NUMBER | Yes | ID of the user to add. |
| `member_role` | NUMBER | No | Role in the group. Allowed values: `0` (member), `2` (moderator). |

## Example

```deluge
response = zoho.directory.addUserToGroup(720000001, 680000001, {"user_id": 151000000001, "member_role": 0}, "zoho_directory_connection");
```

## Response

Success:
```json
{
  "status_code": 201,
  "resource_name": "members",
  "message": "Success",
  "members": {
    "href": "https://directory.zoho.com/api/v1/orgs/720000001/groups/680000001/members/151000000001"
  }
}
```
