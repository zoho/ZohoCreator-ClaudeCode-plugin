# Create Record

Creates a record in a specified module of Zoho Invoice.

## Syntax

```
<variable> = zoho.invoice.create(<module_name>, <org_ID>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Invoice with details of the created record. |
| `<module_name>` | TEXT | Module where the record will be created. Allowed values: `Contacts`, `Invoices`, `Customerpayments`, `Items`, `Estimates`, `Expenses`, `ExpenseCategory`, `Projects` (not in Zoho Creator). |
| `<org_ID>` | TEXT | Organization ID of the Zoho Invoice account. |
| `<data_map>` | KEY-VALUE | Field values for the new record. Keys must follow the Zoho Invoice API field names. |
| `<connection>` | TEXT | Name of the Zoho Invoice connection. |

## Example 1: Create an Invoice with line items

```deluge
line_items = [{"item_id": "30870ab12cd34ef000", "name": "Pendrive", "rate": 500, "quantity": 2}];
values = {"customer_id": "13144ab12cd34ef000", "line_items": line_items};
response = zoho.invoice.create("Invoices", "66482566", values, "invoice_connection");
```

## Example 2: Create a Customer Payment

```deluge
payment = {"customer_id": "13144ab12cd34ef000", "payment_mode": "cheque", "amount": "450", "date": '2024-03-15'};
response = zoho.invoice.create("Customerpayments", "5368abcd", payment, "invoice_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "The payment from the customer has been recorded",
  "payment": {
    "payment_id": "13144ab12cd34ef000",
    "customer_id": "13144ab12cd34ef000",
    "customer_name": "Bowman and Cos",
    "payment_mode": "check",
    "amount": 450.0,
    "unused_amount": 450.0,
    "date": "2024-03-15",
    "currency_code": "INR",
    "exchange_rate": 1.0,
    "template_name": "Elite Template",
    "template_id": "13144ab12cd34ef000",
    "invoices": []
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `6041` | This user is not associated with the CompanyID/CompanyName. |
