# Post to Bot

Posts a message to a subscribed Zoho Cliq bot. If you are the bot admin, the message is visible to all subscribers; otherwise only to you.

**Required scopes:** `ZohoCliq.Messages.CREATE`

## Syntax

```
<variable> = zoho.cliq.postToBot(<bot_name>, <message>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<bot_name>` | TEXT | Name of the bot to post the message to. |
| `<message>` | TEXT, KEY-VALUE, FILE, or LIST of FILE | Message content to post. File and LIST of FILE types are not supported in Zoho Creator. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Example

```deluge
response = zoho.cliq.postToBot("ZohoDeluge", "Hello", "ZohoCliq");
```

Or using key-value format:

```deluge
response = zoho.cliq.postToBot("ZohoDeluge", {"text": "Hello"}, "ZohoCliq");
```

## Response

Success:
```json
{"users": ["666667777"]}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Technical error | `operation_failed` | `{"message": "Sorry, we couldn't process your request due to a technical error. Please try again later."}` |
