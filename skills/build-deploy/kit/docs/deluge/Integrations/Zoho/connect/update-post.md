# Update a post

Updates an existing post in Zoho Connect.

## Syntax

```
<variable> = zoho.connect.updatePost(<scopeID>, <streamID>, <contentMap>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response containing the Stream ID and update status. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<streamID>` | NUMBER | Stream ID of the post to update. |
| `<contentMap>` | KEY-VALUE | Updated content. Accepts all keys supported in [add-post.md](add-post.md). Additional update-only boolean keys: `isCompleted`, `isReopen`, `clearDueDate`, `clearRepetition`, `clearReminder`. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

## Example

```
contentMap = {"message": "This message is being updated"};
postDetails = zoho.connect.updatePost(105000017039001, 105000209401145, contentMap, "ZohoConnect");
```

## Response

Success:
```json
{"id": "105000209401145", "status": "success"}
```

Failure:

| Cause | Response |
|-------|----------|
| Invalid Scope ID | `null` |
| Invalid Stream ID | `{"reason": "This post has been deleted.", "status": "failure"}` |
