# Create Folder

Creates a new folder or subfolder in Zoho Mail. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `ZohoMail.folders.CREATE`

## Syntax

```
<variable> = zoho.mail.createFolder(<folderName>, <parent_folder_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Mail. |
| `<folderName>` | TEXT | Name of the folder to create. |
| `<parent_folder_id>` | NUMBER | ID of the parent folder. Use `0` to create a root-level folder. Use the **get-folders** task to retrieve folder IDs. |
| `<connection>` | TEXT | Zoho Mail connection name. |

## Example 1: Create a root-level folder

```deluge
response = zoho.mail.createFolder("Folder1", 0, "mail_oauth_connection");
```

## Example 2: Create a subfolder

```deluge
response = zoho.mail.createFolder("InboxSubFolder", 6729326000000008021, "mail_oauth_connection");
```

## Response

Success:
```json
{
  "message": "Action createFolder is successful",
  "status": "success"
}
```

Failure:

| Cause | Response |
|-------|----------|
| Disallowed folder name | `{"message": "Error while processing the request! You are not allowed to create folder with this name.", "status": "failure"}` |
