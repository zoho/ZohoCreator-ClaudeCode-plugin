# Mark as Unread

Marks an email as unread in Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.messages.UPDATE`

## Syntax

```
<variable> = zoho.mail.markAsUnread(<message_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<message_id>` | NUMBER | ID of the email to mark as unread. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example

```deluge
response = zoho.mail.markAsUnread(6729326000000548039, "mail_oauth_connection");
```

## Response

Success:
```json
{
  "message": "Action markAsUnread is successful",
  "status": "success"
}
```
