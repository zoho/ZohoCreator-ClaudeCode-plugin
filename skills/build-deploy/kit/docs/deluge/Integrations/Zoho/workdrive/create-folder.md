# Create Folder

Creates a folder inside a specified parent folder under My Folders in Zoho WorkDrive.

## Syntax

```
<response> = zoho.workdrive.createFolder(<folder_name>, <parent_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho WorkDrive with details of the created folder. |
| `<folder_name>` | TEXT | Name of the folder to create. |
| `<parent_id>` | TEXT | ID of the parent folder. Obtain from the WorkDrive URL: `https://workdrive.zoho.com/teams/<team_id>/privatespace/folders/<parent_folder_id>`. |
| `<connection>` | TEXT | Zoho WorkDrive connection name. |

## Example

```deluge
response = zoho.workdrive.createFolder("Subfolder", "o5cfkab12cd34ef56gh78ij90kl7e30c", "workdrive_oauth_connection");
```

## Response

Success:
```json
{
  "data": {
    "id": "o5cfkab12cd34ef56gh78ij90kl0756a",
    "type": "files",
    "attributes": {
      "name": "Subfolder",
      "parent_id": "o5cfkab12cd34ef56gh78ij90kl7e30c",
      "is_folder": true,
      "permalink": "https://workdrive.zoho.com/folder/o5cfkab12cd34ef56gh78ij90kl0756a",
      "status": 1
    }
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Incorrect or unauthorized parent folder ID | `R008` | Unauthorized access. |
