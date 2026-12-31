# Get a post

Fetches the content and details of a specific post in a Zoho Connect network.

## Syntax

```
<variable> = zoho.connect.getPost(<scopeID>, <streamID>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds post details such as content, creator info, and IDs. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<streamID>` | NUMBER | Stream ID of the post. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

## Example

```
postDetails = zoho.connect.getPost(105000017039001, 105000209401145, "ZohoConnect");
```

## Response

Success:
```json
{
  "post": {
    "partitionId": "105000207776548",
    "plainContent": "Tomorrow will be a holiday",
    "networkName": "Trading Corporation",
    "richContent": "Tomorrow will be a holiday",
    "isPrivate": "false",
    "title": "Announcement",
    "partitionType": "2",
    "url": "https://connect.zoho.com/portal/intranet/stream/105000209401145",
    "partitionName": "Test Group",
    "createdBy": {
      "profileUrl": "https://connect.zoho.com/portal/intranet/profile/12345",
      "isBot": "false",
      "isGuest": "false",
      "imageUrl": "https://contacts.zoho.com/file?t=user&ID=12345&fs=thumb",
      "name": "Test User",
      "timeZone": "Asia/Kolkata",
      "language": "en",
      "emailId": "testuser@zylker.com",
      "id": "12345"
    },
    "createdTime": "2018-05-03T10:20+0000",
    "attachmentCount": "0",
    "networkId": "105000017039001",
    "id": "105000209401145"
  },
  "status": "success"
}
```

Failure:

| Cause | Response |
|-------|----------|
| Invalid Scope ID | `null` |
| Invalid Stream ID | `{"reason": "This post has been deleted.", "status": "failure"}` |
