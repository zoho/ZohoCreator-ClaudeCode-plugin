# Get Sheets

Retrieves a list of all worksheets from a specified Zoho Sheet file. After creating or updating a file, wait about a minute for indexing before running this task.

**Scope:** `ZohoSheet.dataAPI.READ`

## Syntax

```
<response> = zoho.sheet.getSheets(<resource_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sheet with worksheet names and IDs. |
| `<resource_id>` | TEXT | ID of the Zoho Sheet file. Obtain from the file URL: `https://sheet.zoho.com/sheet/open/<resource_id>/sheets/<worksheet_name>/ranges/<cell_range>`. |
| `<connection>` | TEXT | Zoho Sheet connection name. |

## Example

```deluge
response = zoho.sheet.getSheets("eev4nab12cd34ef56gh78ij90klcff41", "sheet_connection");
```

## Response

Success:
```json
{
  "worksheet_names": [
    {
      "worksheet_id": "0#",
      "worksheet_name": "Sheet1"
    },
    {
      "worksheet_id": "1#",
      "worksheet_name": "Sheet2"
    }
  ],
  "method": "worksheet.list",
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid resource ID | `2898` | Mentioned resource ID is not valid. |
