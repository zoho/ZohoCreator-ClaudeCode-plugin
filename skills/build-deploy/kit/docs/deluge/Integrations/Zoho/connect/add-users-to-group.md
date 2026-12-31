# Add users to a group

Adds users to a specified group in a Zoho Connect network. Users already in the network are added directly; users outside the network receive an invitation email.

**Note:** Only network or group admins can execute this task. Executing without admin privileges results in a runtime error.

## Syntax

```
<variable> = zoho.connect.addUsersToGroup(<scopeID>, <partitionID>, <email>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the returned response. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<partitionID>` | NUMBER | Partition ID of the group. |
| `<email>` | TEXT | Email address of the user to add. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

## Example

```
userDetails = zoho.connect.addUsersToGroup(105000017039001, 105000207776548, "john@zylker.com", "ZohoConnect");
```

## Response

Success:
```json
{
  "result": "success",
  "profileUrl": "https://connect.zoho.com/portal/intranet/profile/57731234",
  "isBot": "false",
  "isGuest": "false",
  "imageUrl": "https://contacts.zoho.com/file?t=user&ID=57731234&fs=thumb",
  "name": "testuser",
  "memberStatus": "1",
  "timeZone": "IST",
  "language": "en",
  "emailId": "john@zylker.com",
  "id": "57731234"
}
```

Failure:

| Cause | Response |
|-------|----------|
| Invalid Scope ID | `null` |
| Invalid Partition ID, invalid email, or email outside configured domain | `{"response": "invalid request"}` |
