# Get Records

Fetches rows from a specified worksheet of a Zoho Sheet file. Returns up to 1000 rows per call; use `records_start_index` and `count` to paginate beyond 1000 rows. After creating or updating a file, wait about a minute for indexing before running this task.

**Scope:** `ZohoSheet.dataAPI.READ`

## Syntax

```
<response> = zoho.sheet.getRecords(<resource_id>, <worksheet_name>, <query_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sheet with fetched record details. |
| `<resource_id>` | TEXT | ID of the Zoho Sheet file. Obtain from the file URL: `https://sheet.zoho.com/sheet/open/<resource_id>/sheets/<worksheet_name>/ranges/<cell_range>`. |
| `<worksheet_name>` | TEXT | Name of the worksheet to fetch rows from. |
| `<query_map>` | KEY-VALUE | Query parameters to filter or paginate results. Pass `{}` if not used. When passing a filter `criteria`, column names and text values must be enclosed in escaped double-quotes (e.g., `"\"Lead Source\"=\"Trade Show\""`). Supports `and` / `or` operators. |
| `<connection>` | TEXT | Zoho Sheet connection name. |

## Example 1: Fetch all records

```deluge
response = zoho.sheet.getRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", {}, "sheet_connection");
```

## Example 2: Fetch records with criteria

```deluge
response = zoho.sheet.getRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", {"criteria": "\"Lead Source\"=\"Trade Show\"", "records_start_index": "1", "count": "25"}, "sheet_connection");
```

## Example 3: Fetch more than 1000 records

```deluge
response1 = zoho.sheet.getRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", {"records_start_index": 1, "count": 1000}, "sheet_connection");

response2 = zoho.sheet.getRecords("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", {"records_start_index": 1001, "count": 500}, "sheet_connection");
```

## Response

Success:
```json
{
  "method": "worksheet.records.fetch",
  "records": [
    {
      "Lead Source": "Trade Show",
      "Email": "shawn@zylker.com",
      "row_index": 2,
      "Name": "Shawn"
    }
  ],
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid resource ID | `2862` | The workbook does not exist. |
| Incorrect worksheet name | `2863` | The sheet does not exist. |
| Invalid criteria | `2895` | Mentioned criteria is not valid. |
