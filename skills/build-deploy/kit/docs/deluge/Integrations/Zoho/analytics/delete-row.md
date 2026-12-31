# Delete Row

Deletes rows from a Zoho Analytics table that match the specified criteria.

## Syntax

```
<variable> = zoho.reports.deleteRow(<database_name>, <table_name>, <criteria>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Analytics. |
| `<database_name>` | TEXT | Name of the database containing the table. |
| `<table_name>` | TEXT | Name of the table from which rows will be deleted. |
| `<criteria>` | TEXT | Condition that selects the rows to delete. Format: `"<column_name> <operator> '<value>'"`. Supported operators: `=`, `!=`, `<`, `>`, `<=`, `>=`, `LIKE`, `NOT LIKE`, `IN`, `NOT IN`, `BETWEEN` (use as `"BETWEEN '<value1>' AND '<value2>'"`). |
| `<connection>` | TEXT | Name of the Zoho Analytics connection. |

## Example

```deluge
response = zoho.reports.deleteRow("Website", "Search Analytics", "name='John'", "analytics_connection");
```

## Response

Success:
```json
{
  "message": "Deleted Rows"
}
```
