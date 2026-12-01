# Get Message

Retrieves details of a specific email from Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.messages.READ`

## Syntax

```
<variable> = zoho.mail.getMessage(<message_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<message_id>` | NUMBER | ID of the email to retrieve. Use the **get-folders** task to navigate folders and identify message IDs. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example

```deluge
response = zoho.mail.getMessage(6729326000000548039, "mail_oauth_connection");
```

## Response

Success:
```json
{
  "FOLDERNAME": "India-all",
  "FROM": "organic@zylker.com",
  "SENDER": "organic@zylker.com",
  "TO": "\"team@zylker.com\"<team@zylker.com>",
  "CC": "",
  "BCC": "",
  "SUBJECT": "Organic store will open only at 4 pm today.",
  "SENTTIME": "Fri, 07 Jul 2017 11:31:46 +0530",
  "CONTENT": "<div>Hi All, This is to inform you that organic store will open only at 4 pm today.</div>",
  "UUID": "358c12e5-77a7-4120-b6f7-2a007b09ddd7",
  "RETURNPATH": "<organic@zylker.com>"
}
```

Failure:

| Cause | Response |
|-------|----------|
| Incorrect message ID | `{"message": "No data available", "status": "failure"}` |
