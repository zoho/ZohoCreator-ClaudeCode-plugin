# Replace

Finds and replaces all occurrences of specified text in a Zoho Sheet file. The scope can be a row, column, worksheet, or the entire workbook. After creating or updating a file, wait about a minute for indexing before running this task.

**Scope:** `ZohoSheet.dataAPI.UPDATE`, `ZohoSheet.dataAPI.READ`

## Syntax

```
<response> = zoho.sheet.replace(<resource_id>, <scope>, <search_text>, <replace_with>, <worksheet_name>, <row_index/column_index>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sheet with matched and replaced cell details. |
| `<resource_id>` | TEXT | ID of the Zoho Sheet file. Obtain from the file URL: `https://sheet.zoho.com/sheet/open/<resource_id>/sheets/<worksheet_name>/ranges/<cell_range>`. |
| `<scope>` | TEXT | Scope of the replacement. Allowed values: `"workbook"`, `"worksheet"`, `"row"`, `"column"`. |
| `<search_text>` | TEXT | Text to find. Search is case-insensitive. |
| `<replace_with>` | TEXT | Replacement text. |
| `<worksheet_name>` | TEXT | Name of the worksheet. Required if scope is `"worksheet"`, `"row"`, or `"column"`. Pass `""` to skip for `"workbook"` scope. |
| `<row_index/column_index>` | NUMBER | Index of the row or column. Required if scope is `"row"` or `"column"`. Column index uses numeric equivalent (A=1, AA=27). Pass `0` to skip for other scopes. |
| `<connection>` | TEXT | Zoho Sheet connection name. |

## Example 1: Replace text in entire workbook

```deluge
response = zoho.sheet.replace("eev4nab12cd34ef56gh78ij90klcff41", "workbook", "Trade Show", "Event", "", 0, "sheet_connection");
```

## Example 2: Replace text in a specific column

```deluge
response = zoho.sheet.replace("eev4nab12cd34ef56gh78ij90klcff41", "column", "High", "Closed", "Sheet1", 5, "sheet_connection");
```

## Response

Success:
```json
{
  "cells": [
    {
      "row_index": 2,
      "cell_value": "Closed",
      "sheet_name": "Sheet1",
      "column_index": 5
    }
  ],
  "method": "replace",
  "matches_found": 1,
  "status": "success"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid resource ID | `2862` | The workbook does not exist. |
| Incorrect worksheet name | `2863` | The sheet does not exist. |
| Missing column index | `2831` | The parameter [column] required for processing this request is missing. |
| Missing row index | `2831` | The parameter [row] required for processing this request is missing. |
| Missing worksheet name | `2831` | The parameter [worksheet_name or worksheet_id] required for processing this request is missing. |
| Missing search text | `2831` | The parameter [search] required for processing this request is missing. |
