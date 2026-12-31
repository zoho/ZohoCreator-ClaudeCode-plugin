# Create Team Folder

Creates a team folder for a specified team in Zoho WorkDrive.

## Syntax

```
<response> = zoho.workdrive.createTeamFolder(<folder_name>, <parent_id>, <description>, <is_public_within_team>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho WorkDrive with details of the created team folder. |
| `<folder_name>` | TEXT | Name of the team folder to create. |
| `<parent_id>` | TEXT | ID of the team for which the folder is created. Obtain from the WorkDrive URL: `https://workdrive.zoho.com/home/teams/<parent_team_id>/privatespace/folders/files`. |
| `<description>` | TEXT | Description of the team folder. |
| `<is_public_within_team>` | BOOLEAN | Visibility of the folder. `true` for public, `false` for private. |
| `<connection>` | TEXT | Zoho WorkDrive connection name. |

## Example

```deluge
response = zoho.workdrive.createTeamFolder("Marketing", "af0u7ab12cd34ef56gh78ij90klee228", "Marketing team folder", false, "workdrive_oauth_connection");
```

## Response

Success:
```json
{
  "data": {
    "id": "o5cfkab12cd34ef56gh78ij90kl9644a",
    "type": "workspaces",
    "attributes": {
      "name": "Marketing",
      "description": "Marketing team folder",
      "is_public_within_team": false,
      "parent_id": "af0u7ab12cd34ef56gh78ij90klee228",
      "created_by": "Shawn",
      "status": 1
    }
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Incorrect or unauthorized parent team ID | `R008` | Unauthorized access. |
| Team folder with same name already exists | `R003` | Workspace with same name exists in your team. Please use a different name. |
| Null or missing folder name | `F000` | General Exception. |
