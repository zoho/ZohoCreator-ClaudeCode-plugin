# Update Record

Updates a record in a specified Zoho Invoice module using the record ID. Note: records other than the ones being updated will be deleted automatically.

## Syntax

```
<variable> = zoho.invoice.update(<module_name>, <org_ID>, <record_ID>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Invoice with details of the updated record. |
| `<module_name>` | TEXT | Module where the record will be updated. Allowed values: `Contacts`, `Invoices`, `Customerpayments`, `Items`, `Estimates`, `Expenses`, `ExpenseCategory`, `Projects` (not in Zoho Creator). |
| `<org_ID>` | TEXT | Organization ID of the Zoho Invoice account. |
| `<record_ID>` | TEXT | ID of the record to update. |
| `<data_map>` | KEY-VALUE | Field values to update. Keys must follow the Zoho Invoice API field names. |
| `<connection>` | TEXT | Name of the Zoho Invoice connection. |

## Example

```deluge
contact_persons = [{"first_name": "Bettie", "last_name": "Bee"}, {"first_name": "Carol", "last_name": "Kaye"}];
contact_map = {"contact_persons": contact_persons};
response = zoho.invoice.update("Contacts", "5368abcd", "13144ab12cd34ef000", contact_map, "invoice_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "Contact information has been saved.",
  "contact": {
    "contact_id": "13144ab12cd34ef000",
    "contact_name": "Billie Beth",
    "company_name": "Billie Beth",
    "contact_type": "customer",
    "status": "active",
    "currency_code": "INR",
    "currency_symbol": "Rs.",
    "payment_terms": 0,
    "payment_terms_label": "Due On Receipt",
    "contact_persons": [
      {
        "contact_person_id": "13144ab12cd34ef001",
        "first_name": "Bettie",
        "last_name": "Bee",
        "is_primary_contact": true
      },
      {
        "contact_person_id": "13144ab12cd34ef002",
        "first_name": "Carol",
        "last_name": "Kaye",
        "is_primary_contact": false
      }
    ],
    "billing_address": {},
    "shipping_address": {},
    "created_time": "2024-03-15T16:08:55+0530",
    "last_modified_time": "2024-03-15T16:15:49+0530"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `6041` | This user is not associated with the CompanyID/CompanyName. |
