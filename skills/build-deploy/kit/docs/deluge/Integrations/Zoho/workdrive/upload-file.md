# Upload File

Uploads a file to a specified folder in Zoho WorkDrive. File size must not exceed 50 MB in Zoho Creator.

## Syntax

```
<response> = zoho.workdrive.uploadFile(<file>, <folder_id>, <file_name>, <override_name_exist>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho WorkDrive with details of the uploaded file. |
| `<file>` | FILE | The file to upload. Can be fetched from a URL using `invokeurl` or from a Zoho Creator file upload field. |
| `<folder_id>` | TEXT | ID of the destination folder. Obtain from the WorkDrive URL: `https://workdrive.zoho.com/home/teams/<team_id>/privatespace/folders/<folder_id>`. |
| `<file_name>` | TEXT | Name of the file, URL-encoded with UTF-8 charset. |
| `<override_name_exist>` | BOOLEAN | If `true`, replaces an existing file with the same name. If `false`, uploads as a new file. |
| `<connection>` | TEXT | Zoho WorkDrive connection name. |

## Example

```deluge
file_name = encodeUrl("invoice.pdf");
sample_file = invokeurl[url: "https://example.com/sample.pdf" type: GET];

response = zoho.workdrive.uploadFile(sample_file, "g4xh1ab12cd34ef56gh78ij90klb0d05", file_name, false, "workdrive_connection");
```

## Response

Success:
```json
{
  "data": [
    {
      "type": "files",
      "attributes": {
        "resource_id": "g4xh1ab12cd34ef56gh78ij90kl100c5",
        "parent_id": "g4xh1ab12cd34ef56gh78ij90klb0d05",
        "FileName": "invoice.pdf"
      }
    }
  ]
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid folder ID | `F6003` | Invalid Param found. |
