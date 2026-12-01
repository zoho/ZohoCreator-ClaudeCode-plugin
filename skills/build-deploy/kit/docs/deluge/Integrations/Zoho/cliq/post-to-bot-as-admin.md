# Post to Bot as Admin

Posts a message as admin to a subscribed Zoho Cliq bot. All bot subscribers receive the message. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Messages.CREATE`

## Syntax

```
<variable> = zoho.cliq.postToBotAsAdmin(<bot_name>, <message>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<bot_name>` | TEXT | Name of the bot to post the message to. |
| `<message>` | TEXT, KEY-VALUE, FILE, or LIST of FILE | Message content to post. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Example

```deluge
response = zoho.cliq.postToBotAsAdmin("ZohoDeluge", "Hello", "ZohoCliq");
```

Or using key-value format:

```deluge
response = zoho.cliq.postToBotAsAdmin("ZohoDeluge", {"text": "Hello"}, "ZohoCliq");
```

## Response

Success:
```json
{"users": ["666667777"]}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Incorrect bot name | `operation_failed` | `{"message": "Sorry, we couldn't process your request due to a technical error. Please try again later."}` |
