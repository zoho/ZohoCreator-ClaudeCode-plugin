# Insert CSV

Inserts CSV data into a specified worksheet of a Zoho Sheet file at the given row and column position. Data is inserted at the specified cell — it does not append after the last used row. After creating or updating a file, wait about a minute for indexing before running this task.

**Scope:** `ZohoSheet.dataAPI.UPDATE`, `ZohoSheet.dataAPI.READ`

## Syntax

```
<response> = zoho.sheet.insertCSV(<resource_id>, <worksheet_name>, <csv_data>, <row>, <column>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sheet with task status. |
| `<resource_id>` | TEXT | ID of the Zoho Sheet file. Obtain from the file URL: `https://sheet.zoho.com/sheet/open/<resource_id>/sheets/<worksheet_name>/ranges/<cell_range>`. |
| `<worksheet_name>` | TEXT | Name of the worksheet to insert data into. |
| `<csv_data>` | TEXT / FILE | CSV data to insert. Use `\n` to separate multiple rows. |
| `<row>` | NUMBER | Row index of the starting cell. |
| `<column>` | NUMBER | Column index of the starting cell. Indexing starts at 1 (A=1, AA=27). |
| `<connection>` | TEXT | Zoho Sheet connection name. |

## Example 1: Insert a single row

```deluge
response = zoho.sheet.insertCSV("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", "Ben,ben@zylker.com,Trade Show,350,High", 1, 1, "sheet_connection");
```

## Example 2: Insert multiple rows

```deluge
response = zoho.sheet.insertCSV("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", "Advertisement,200,High\nTrade Show,100,Medium", 1, 1, "sheet_connection");
```

## Example 3: Insert at a specific cell

```deluge
response = zoho.sheet.insertCSV("eev4nab12cd34ef56gh78ij90klcff41", "Sheet1", "Advertisement,200,High", 8, 3, "sheet_connection");
```

## Example 4: Fetch CSV from a URL and insert

```deluge
csv_data = invokeurl[url: "https://example.com/sample-data.csv" type: GET];

response = zoho.sheet.insertCSV("eev4nab12cd34ef56gh78ij90klcff41", "Sheet2", csv_data, 1, 1, "sheet_connection");
```

## Response

Success:
```json
{
  "method": "worksheet.csvdata.set",
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid resource ID | `2862` | The workbook does not exist. |
| Incorrect worksheet name | `2863` | The sheet does not exist. |
