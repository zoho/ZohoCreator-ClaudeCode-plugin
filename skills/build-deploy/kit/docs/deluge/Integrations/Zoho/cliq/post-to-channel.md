# Post to Channel

Posts a message to a Zoho Cliq channel you are a member of.

**Required scopes:** `ZohoCliq.Messages.CREATE`

## Syntax

```
<variable> = zoho.cliq.postToChannel(<channel_name>, <message>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<channel_name>` | TEXT | Name of the channel to post the message to. |
| `<message>` | TEXT, KEY-VALUE, FILE, or LIST of FILE | Message content to post. File and LIST of FILE types are not supported in Zoho Creator. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Example

```deluge
response = zoho.cliq.postToChannel("DelugeChannel", "Hello", "ZohoCliq");
```

Or using key-value format:

```deluge
response = zoho.cliq.postToChannel("DelugeChannel", {"text": "Hello"}, "ZohoCliq");
```

## Response

Success:
```json
{"status": "success"}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Non-existent channel | `channel_not_exists` | `{"message": "Whoa! Looks like this channel does not exist."}` |
