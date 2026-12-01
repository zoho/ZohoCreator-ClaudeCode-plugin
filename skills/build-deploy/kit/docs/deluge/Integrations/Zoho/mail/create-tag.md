# Create Tag

Creates a tag with a specified color in Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.tags.CREATE`

## Syntax

```
<variable> = zoho.mail.createTag(<tag_name>, <color>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<tag_name>` | TEXT | Name of the tag to create. |
| `<color>` | TEXT | Hex color code for the tag (e.g., `#FF6F61`). |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example

```deluge
response = zoho.mail.createTag("blog", "#FF6F61", "mail_oauth_connection");
```

## Response

Success:
```json
{
  "message": "Action createLabel is successful",
  "status": "success"
}
```

Failure:

| Cause | Response |
|-------|----------|
| Tag name already exists | `{"message": "Label blog already exists", "status": "failure"}` |
