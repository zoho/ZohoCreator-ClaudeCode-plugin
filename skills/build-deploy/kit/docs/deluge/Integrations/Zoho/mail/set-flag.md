# Set Flag

Flags an email in Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.messages.UPDATE`

## Syntax

```
<variable> = zoho.mail.setFlag(<message_id>, <flag_name>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<message_id>` | NUMBER | ID of the email to flag. |
| `<flag_name>` | TEXT | Name of the flag. Allowed values: `info`, `followup`, `important`. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example

```deluge
response = zoho.mail.setFlag(6729326000000548039, "important", "mail_oauth_connection");
```

## Response

Success:
```json
{
  "message": "Action markFlag is successful",
  "status": "success"
}
```
