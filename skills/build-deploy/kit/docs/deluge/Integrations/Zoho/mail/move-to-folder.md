# Move to Folder

Moves an email from one folder to another in Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.messages.UPDATE`

## Syntax

```
<variable> = zoho.mail.moveToFolder(<message_id>, <folder_id>/<folder_path>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<message_id>` | NUMBER | ID of the email to move. |
| `<folder_id>` / `<folder_path>` | NUMBER / TEXT | ID or path of the destination folder. Use the **get-folders** task to retrieve folder IDs. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example 1: Move using folder ID

```deluge
response = zoho.mail.moveToFolder(6729326000001837113, 6729326000000008021, "mail_oauth_connection");
```

## Example 2: Move using folder path

```deluge
response = zoho.mail.moveToFolder(6729326000001837113, "/inbox/folder1", "mail_oauth_connection");
```

## Response

Success:
```json
{
  "message": "Action moveMessage is successful",
  "status": "success"
}
```

Failure:

| Cause | Response |
|-------|----------|
| Folder does not exist | `{"message": "Error while processing the request! Folder does not exist", "status": "failure"}` |
