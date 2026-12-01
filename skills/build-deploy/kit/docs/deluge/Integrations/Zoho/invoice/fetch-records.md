# Fetch Records

Fetches records from a specified module in Zoho Invoice. Optionally filter, search, and sort the results.

## Syntax

```
<variable> = zoho.invoice.getRecords(<module_name>, <org_ID>, <search_map>, <searchText>, <sortColumn>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Invoice with the list of fetched records. |
| `<module_name>` | TEXT | Module to fetch records from. Allowed values: `Contacts`, `Invoices`, `Customerpayments`, `Items`, `Estimates`, `Expenses`, `ExpenseCategory`, `Projects` (not in Zoho Creator). |
| `<org_ID>` | TEXT | Organization ID of the Zoho Invoice account. |
| `<search_map>` | KEY-VALUE / TEXT | Filters records. As key-value, uses Zoho Invoice API query parameters. As text, uses the API's `filter_by` value. |
| `<searchText>` | TEXT | Searches records based on field values (Zoho Invoice API `search_text` parameter). |
| `<sortColumn>` | TEXT | Sorts records by the specified field. Values vary by module. |
| `<connection>` | TEXT | Name of the Zoho Invoice connection. |

## Example 1: Fetch all items

```deluge
response = zoho.invoice.getRecords("Items", "53824601", {"":""}, "", "", "invoice_connection");
```

## Example 2: Filter by status

```deluge
response = zoho.invoice.getRecords("Items", "53824601", {"filter_by": "Status.Active"}, "", "", "invoice_connection");
```

## Example 3: Search by name

```deluge
response = zoho.invoice.getRecords("Items", "53824601", {"name": "Pendrive"}, "", "", "invoice_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "items": [
    {
      "item_id": "30870ab12cd34ef000",
      "name": "Pendrive",
      "item_name": "02-Mar-2018 06:03:12",
      "rate": 350.0,
      "purchase_rate": 400.0,
      "product_type": "goods",
      "status": "active",
      "source": "api",
      "is_linked_with_zohocrm": true,
      "zcrm_product_id": "23033ab12cd34ef000",
      "created_time": "2024-03-15T19:33:12+0530",
      "last_modified_time": "2024-03-15T14:34:43+0530"
    }
  ],
  "page_context": {
    "page": 1,
    "per_page": 200,
    "has_more_page": false,
    "report_name": "Items",
    "applied_filter": "Status.All",
    "sort_column": "rate",
    "sort_order": "A",
    "search_criteria": [
      {"column_name": "name", "comparator": "equal", "search_text": "Pendrive"}
    ]
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `6041` | This user is not associated with the CompanyID/CompanyName. |
| Invalid search parameter | `2` | Invalid value passed for filter_by |
