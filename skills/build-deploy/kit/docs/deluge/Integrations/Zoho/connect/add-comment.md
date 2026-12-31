# Add a comment

Adds a comment to a post in a Zoho Connect network, or replies to an existing comment by specifying its comment ID.

## Syntax

```
<variable> = zoho.connect.addComment(<scopeID>, <streamID>, <commentMap>, <commentID>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response containing the comment ID and status. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<streamID>` | NUMBER | Stream ID of the post. |
| `<commentMap>` | KEY-VALUE | Comment content. See keys below. |
| `<commentID>` | NUMBER | ID of the comment to reply to. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

### commentMap keys

| Key | Data type | Required | Description |
|-----|-----------|----------|-------------|
| `message` | TEXT | Yes | Comment text. Max 25,000 characters. Supports HTML formatting (bold, italic, underline, lists, blockquote, highlight, strikethrough) and mentions (user, group, org-group). |
| `fileIds` | TEXT | No | Comma-separated file IDs to attach. Max 10 files. |

## Example

```
commentMap = {"message": "This is a test comment"};
commentDetails = zoho.connect.addComment(105000017039001, 105000210839094, commentMap, 105000209424600, "ZohoConnect");
```

## Response

Success:
```json
{"id": "105000209424697", "status": "success"}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid Scope ID | `null` |
| Invalid Stream ID | `{"response": "invalid request"}` |
