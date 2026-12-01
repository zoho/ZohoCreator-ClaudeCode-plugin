# Get Labels

Retrieves all label names from a Zoho Mail account. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.tags.READ`

## Syntax

```
<variable> = zoho.mail.getLabels(<connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example

```deluge
response = zoho.mail.getLabels("mail_oauth_connection");
```

## Response

Success:
```json
[
  {
    "COLOR": "#FFD700",
    "ID": 6729326000000008027,
    "NAME": "Notification"
  },
  {
    "COLOR": "#FFD700",
    "ID": 6729326000000008029,
    "NAME": "NewsLetter"
  },
  {
    "COLOR": "#FFD700",
    "ID": 6729326000000008031,
    "NAME": "Blog"
  }
]
```
