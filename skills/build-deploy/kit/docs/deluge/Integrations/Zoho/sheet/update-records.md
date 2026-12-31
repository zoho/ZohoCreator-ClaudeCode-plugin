# Update Records

Updates rows in a Zoho Sheet worksheet that match the specified criteria. Text values in criteria must be enclosed in escaped double-quotes (e.g., `"\"Name\"=\"John\"""`). Use `and` / `or` to combine multiple conditions. After creating or updating a file, wait about a minute for indexing before running this task.

**Scope:** `ZohoSheet.dataAPI.UPDATE`, `ZohoSheet.dataAPI.READ`

## Syntax

```
<response> = zoho.sheet.updateRecords(<resource_id>, <worksheet_name>, <criteria>, <data_map>, <optional_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sheet with updated record count and task status. |
| `<resource_id>` | TEXT | ID of the Zoho Sheet file. Obtain from the file URL: `https://sheet.zoho.com/sheet/open/<resource_id>/sheets/<worksheet_name>/ranges/<cell_range>`. |
| `<worksheet_name>` | TEXT | Name of the worksheet where rows need to be updated. |
| `<criteria>` | TEXT | Filter condition to identify rows to update. Pass `""` to update all rows. |
| `<data_map>` | KEY-VALUE | New values for the matching rows. Keys must be column header names. |
| `<optional_map>` | KEY-VALUE | Additional query parameters. Pass `{}` if not used. |
| `<connection>` | TEXT | Zoho Sheet connection name. |

## Example 1: Update all matching records

```deluge
response = zoho.sheet.updateRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", "\"User Count\">=200", {"Priority": "High"}, {}, "sheet_connection");
```

## Example 2: Update only the first matching record

```deluge
response = zoho.sheet.updateRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", "\"User Count\">=200", {"Priority": "High"}, {"first_match_only": "true"}, "sheet_connection");
```

## Response

Success:
```json
{
  "no_of_affected_rows": 10,
  "method": "worksheet.records.update",
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid resource ID | `2862` | The workbook does not exist. |
| Incorrect worksheet name | `2863` | The sheet does not exist. |
| Invalid criteria | `2895` | Mentioned criteria is not valid. |
