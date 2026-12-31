# Post to Chat as Admin

Posts a message as admin to a contact's chat window in Zoho Cliq. The recipient sees the sender as admin. The first member in the organization to save a task is considered the admin. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Messages.CREATE`

## Syntax

```
<variable> = zoho.cliq.postToChatAsAdmin(<chat_ID>, <message>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<chat_ID>` | TEXT or NUMBER | Chat ID of the recipient. |
| `<message>` | TEXT, KEY-VALUE, FILE, or LIST of FILE | Message content to post. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Example

```deluge
response = zoho.cliq.postToChatAsAdmin("2230642502702656126", "Hello", "ZohoCliq");
```

Or using key-value format:

```deluge
response = zoho.cliq.postToChatAsAdmin("2230642502702656126", {"text": "Hello"}, "ZohoCliq");
```

## Response

Success:
```json
{"status": "success"}
```
