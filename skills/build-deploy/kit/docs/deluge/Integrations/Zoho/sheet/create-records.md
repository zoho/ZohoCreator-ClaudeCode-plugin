# Create Records

Inserts one or more rows of data into a specified worksheet of a Zoho Sheet file. After creating or updating a file, wait about a minute for indexing before running this task.

**Scope:** `ZohoSheet.dataAPI.UPDATE`, `ZohoSheet.dataAPI.READ`

## Syntax

```
<response> = zoho.sheet.createRecords(<resource_id>, <worksheet_name>, <row_data>, <query_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sheet with row details and task status. |
| `<resource_id>` | TEXT | ID of the Zoho Sheet file. Obtain from the file URL: `https://sheet.zoho.com/sheet/open/<resource_id>/sheets/<worksheet_name>/ranges/<cell_range>`. |
| `<worksheet_name>` | TEXT | Name of the worksheet to insert data into. |
| `<row_data>` | KEY-VALUE / LIST | Row values to insert. Use a KEY-VALUE for a single row or a LIST of KEY-VALUE maps for multiple rows. Keys must match column headers. |
| `<query_map>` | KEY-VALUE | Additional query parameters. Pass `{}` if not used. |
| `<connection>` | TEXT | Zoho Sheet connection name. |

## Example 1: Insert a single row

```deluge
response = zoho.sheet.createRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", {"Email": "shawn@zylker.com", "Name": "Shawn", "Lead Source": "Trade Show"}, {}, "sheet_connection");
```

## Example 2: Insert multiple rows

```deluge
response = zoho.sheet.createRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", [{"Email": "shawn@zylker.com", "Name": "Shawn", "Lead Source": "Trade Show"}, {"Email": "brent@zylker.com", "Name": "Brent", "Lead Source": "Advertisement"}], {}, "sheet_connection");
```

## Example 3: Insert into a table with header not in the first row

```deluge
response = zoho.sheet.createRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", {"Email": "shawn@zylker.com", "Name": "Shawn", "Lead Source": "Trade Show"}, {"header_row": 3}, "sheet_connection");
```

## Response

Success:
```json
{
  "start_column": 1,
  "method": "worksheet.jsondata.append",
  "start_row": 2,
  "sheet_name": "Sheet1",
  "end_row": 2,
  "end_column": 3,
  "status": "success"
}
```

If the row data contains a header not present in the sheet, a `warning` field is included in the success response:
```json
{
  "warning": "Extra header found - Company",
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid resource ID | `2862` | The workbook does not exist. |
| Incorrect worksheet name | `2863` | The sheet does not exist. |
| Non-existent header values | `2893` | No such header found. |
