# Post to User

Posts a message to a member in your organization on Zoho Cliq using their email ID or ZUID. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Messages.CREATE`

## Syntax

```
<variable> = zoho.cliq.postToUser(<email_ID_or_ZUID>, <message>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<email_ID_or_ZUID>` | TEXT | Email ID or ZUID of the recipient. |
| `<message>` | TEXT, KEY-VALUE, FILE, or LIST of FILE | Message content to post. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Example

```deluge
response = zoho.cliq.postToUser("shawn@zylker.com", "Hello", "ZohoCliq");
```

Or using ZUID and key-value format:

```deluge
response = zoho.cliq.postToUser("66667777", {"text": "Hello"}, "ZohoCliq");
```

## Response

Success:
```json
{"status": "success"}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Non-existent email ID or ZUID | `operation_failed` | `{"message": "Sorry, we couldn't process your request due to a technical error. Please try again later."}` |
