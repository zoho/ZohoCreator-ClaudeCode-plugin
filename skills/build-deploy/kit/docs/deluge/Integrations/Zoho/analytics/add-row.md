# Add Row

Inserts a new row into a specified table within a Zoho Analytics database.

## Syntax

```
<variable> = zoho.reports.createRow(<database_name>, <table_name>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Analytics with details of the created row. |
| `<database_name>` | TEXT | Name of the database containing the target table. |
| `<table_name>` | TEXT | Name of the table where the row will be added. |
| `<data_map>` | KEY-VALUE | Key-value pairs where keys are column names and values are the corresponding entries. Values must match the column data type. |
| `<connection>` | TEXT | Name of the Zoho Analytics connection. |

## Example

```deluge
row_info = {"Region": "India", "Product Category": "Business Process", "Product": "Creator", "Customer Name": "John", "Sales": 1000};
response = zoho.reports.createRow("Website", "Search Analytics", row_info, "analytics_connection");
```

## Response

Success:
```json
{
  "Region": "India",
  "Product Category": "Business Process",
  "Product": "Creator",
  "Customer Name": "John",
  "Sales": "1000"
}
```
