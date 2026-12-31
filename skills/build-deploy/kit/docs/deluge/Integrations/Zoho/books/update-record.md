# Update Record in Zoho Books

Updates a record in a specified Zoho Books module using the record ID.

## Syntax

```
<variable> = zoho.books.updateRecord(<module_name>, <org_ID>, <record_ID>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Books. |
| `<module_name>` | TEXT | Zoho Books module where the record will be updated. |
| `<org_ID>` | TEXT | Organization ID of the Zoho Books account. |
| `<record_ID>` | TEXT | ID of the record to be updated. |
| `<data_map>` | KEY-VALUE | Field names and their updated values. |
| `<connection>` | TEXT | Link name of the Zoho Books connection. |

## Example

The following script updates the line items of an invoice. Line items not included in the update are deleted automatically.

```
lineItems = List();
lineItems.add({"item_id": "1460635000000040015", "rate": "500", "quantity": 12});
lineItems.add({"item_id": "1460635000000040015", "rate": "550", "quantity": 12});

response = zoho.books.updateRecord("Invoices", "537903209", "1460635000000110003", {"line_items": lineItems}, "books_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "Invoice information has been updated.",
  "invoice": {
    "invoice_id": "1460635000000110003",
    "invoice_number": "INV-000196",
    "customer_name": "Bowman and Co",
    "status": "draft",
    "date": "2017-11-08",
    "due_date": "2017-11-08",
    "total": 14112.0,
    "balance": 14112.0,
    "currency_code": "INR"
  }
}
```

Failure:
| Cause | Error Code | Response |
|-------|------------|----------|
| Incorrect record ID | -1 | `Resource does not exist.` |
| Incorrect organization ID | 6041 | `This user is not associated with the CompanyID/CompanyName:53792.` |
