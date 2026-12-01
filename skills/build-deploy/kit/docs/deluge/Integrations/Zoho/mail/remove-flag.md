# Remove Flag

Removes a flag from a previously flagged email in Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.messages.UPDATE`

## Syntax

```
<variable> = zoho.mail.removeFlag(<message_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<message_id>` | NUMBER | ID of the email to unflag. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example

```deluge
response = zoho.mail.removeFlag(6729326000000548039, "mail_oauth_connection");
```

## Response

Success:
```json
{
  "message": "Action markFlag is successful",
  "status": "success"
}
```
