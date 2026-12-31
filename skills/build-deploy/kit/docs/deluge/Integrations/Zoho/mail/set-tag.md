# Set Tag

Assigns one or more tags to a specific email in Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.messages.UPDATE`

## Syntax

```
<variable> = zoho.mail.setTag(<message_id>, <tag>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<message_id>` | NUMBER | ID of the email to tag. |
| `<tag>` | NUMBER / TEXT / LIST | Tag ID (NUMBER), tag name (TEXT), or a list of tag IDs (LIST) for multiple tags. Use the **get-labels** task to retrieve tag IDs and names. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example 1: Set tag by ID

```deluge
response = zoho.mail.setTag(6729326000001836629, 6729326000000548039, "mail_oauth_connection");
```

## Example 2: Set tag by name

```deluge
response = zoho.mail.setTag(6729326000001836629, "blog", "mail_oauth_connection");
```

## Example 3: Set multiple tags

```deluge
tag_ids = {266980000000005034, 266980000000005036, 266980000000014001};
response = zoho.mail.setTag(6729326000001836629, tag_ids, "mail_oauth_connection");
```

## Response

Success:
```json
{
  "message": "Action markLabels is successful",
  "status": "success"
}
```

Failure:

| Cause | Response |
|-------|----------|
| Invalid tag ID | `{"message": "Error while processing the request! The label with label-id(s) [6729326000000008027] are not available", "status": "failure"}` |
