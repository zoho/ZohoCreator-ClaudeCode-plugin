# Send a private message

Posts a private message in a Zoho Connect network. The message is visible only to the sender.

## Syntax

```
<variable> = zoho.connect.sendMePrivateMessage(<messageContent>, <scopeID>, <connectionName>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response containing the message status and Stream ID. |
| `<messageContent>` | TEXT | Content of the private message. |
| `<scopeID>` | NUMBER | Scope ID of the network. |
| `<connectionName>` | TEXT | Zoho Connect connection name. Required in Zoho Cliq; not applicable in Zoho Creator. |

## Example

```
messageDetails = zoho.connect.sendMePrivateMessage("Please call me at 4 PM", 105000017039001, "ZohoConnect");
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
