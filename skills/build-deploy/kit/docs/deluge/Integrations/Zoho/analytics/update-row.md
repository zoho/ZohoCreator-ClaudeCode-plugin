# Update Row

Updates rows in a Zoho Analytics table that match the specified criteria.

## Syntax

```
<variable> = zoho.reports.updateData(<database_name>, <table_name>, <data_map>, <criteria>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Analytics. |
| `<database_name>` | TEXT | Name of the database containing the table. |
| `<table_name>` | TEXT | Name of the table containing rows to update. |
| `<data_map>` | KEY-VALUE | Key-value pairs where keys are column names and values are the updated entries. Values must match the column data type. |
| `<criteria>` | TEXT | Condition that selects the rows to update. Format: `"<column_name> <operator> '<value>'"`. Supported operators: `=`, `!=`, `<`, `>`, `<=`, `>=`, `LIKE`, `NOT LIKE`, `IN`, `NOT IN`, `BETWEEN` (use as `"BETWEEN '<value1>' AND '<value2>'"`). Pass an empty string to update all rows. |
| `<connection>` | TEXT | Name of the Zoho Analytics connection. |

## Example

```deluge
response = zoho.reports.updateData("Website", "Search Analytics", {"name": "Tony"}, "name='John'", "analytics_connection");
```

## Response

Success:
```json
{
  "updatedRows": "1",
  "updatedColumns": ["name"]
}
```
