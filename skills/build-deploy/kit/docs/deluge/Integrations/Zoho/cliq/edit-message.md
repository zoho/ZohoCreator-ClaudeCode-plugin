# Edit Message

Edits an existing message in a Zoho Cliq chat. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Messages.UPDATE`

## Syntax

```
<variable> = zoho.cliq.editMessage(<chat_ID>, <message_ID>, <updated_message>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<chat_ID>` | TEXT or NUMBER | Chat ID of the recipient's chat containing the message to edit. |
| `<message_ID>` | TEXT | ID of the message to edit. |
| `<updated_message>` | TEXT or KEY-VALUE | Updated message content. When using key-value format, see keys below. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

### updated_message keys

| Key | Data type | Required | Description |
|-----|-----------|----------|-------------|
| `text` | TEXT | Yes | Updated message content. |
| `notify_edit` | Boolean | No | Whether to notify recipients of the edit. |

## Example

```deluge
response = zoho.cliq.editMessage("2230642502702656126", "1591234567897_3354987654321396", "Hello", "ZohoCliq");
```

Or using key-value format:

```deluge
response = zoho.cliq.editMessage("2230642502702656126", "1591234567897_3354987654321396", {"text": "Hello", "notify_edit": true}, "ZohoCliq");
```

## Response

Success:
```json
{"status": "success"}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Incorrect chat ID | `operation_failed` | — |
| Incorrect message ID | `operation_failed` | `{"message": "Sorry, we couldn't process your request due to a technical error. Please try again later."}` |
