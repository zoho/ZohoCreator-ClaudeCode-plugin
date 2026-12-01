# Fetch Record By ID

Fetches a specific record from a Zoho Invoice module using the record ID.

## Syntax

```
<variable> = zoho.invoice.getRecordById(<module_name>, <org_ID>, <record_ID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Invoice with details of the fetched record. |
| `<module_name>` | TEXT | Module from which the record will be fetched. Allowed values: `Contacts`, `Invoices`, `Customerpayments`, `Items`, `Estimates`, `Expenses`, `ExpenseCategory`, `Projects` (not in Zoho Creator). |
| `<org_ID>` | TEXT | Organization ID of the Zoho Invoice account. |
| `<record_ID>` | BIGINT | ID of the record to fetch. |
| `<connection>` | TEXT | Name of the Zoho Invoice connection. |

## Example

```deluge
response = zoho.invoice.getRecordById("Items", "5368abcd", "13144ab12cd34ef000", "invoice_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "item": {
    "item_id": "13144ab12cd34ef000",
    "name": "pendrive",
    "rate": 500.0,
    "pricebook_rate": 500.0,
    "status": "active",
    "source": "api",
    "is_linked_with_zohocrm": false,
    "created_time": "2024-03-15T13:16:39+0530",
    "last_modified_time": "2024-03-15T13:16:39+0530"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `6041` | This user is not associated with the CompanyID/CompanyName. |
