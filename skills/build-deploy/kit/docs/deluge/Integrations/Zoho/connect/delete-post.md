# Delete a post

Deletes a post in a Zoho Connect network.

## Syntax

```
<variable> = zoho.connect.deletePost(<scopeID>, <streamID>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the returned response. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<streamID>` | NUMBER | Stream ID of the post to delete. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

## Example

```
postDetails = zoho.connect.deletePost(105000017039001, 105000209401145, "ZohoConnect");
```

## Response

Success:
```json
{"status": "success"}
```

Failure:

| Cause | Response |
|-------|----------|
| Invalid Scope ID | `null` |
| Invalid Stream ID or post already deleted | `{"reason": "This post has been deleted.", "status": "failure"}` |
