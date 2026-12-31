# Create Record in Zoho Books

Creates a record in a specified Zoho Books module.

## Syntax

```
<variable> = zoho.books.createRecord(<module_name>, <org_ID>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Books. |
| `<module_name>` | TEXT | Zoho Books module where the record will be created. |
| `<org_ID>` | TEXT | Organization ID of the Zoho Books account. |
| `<data_map>` | KEY-VALUE | Field names and their values for the new record. |
| `<connection>` | TEXT | Link name of the Zoho Books connection. |

## Example 1: Create a contact record

```
response = zoho.books.createRecord("Contacts", "537903209", {"contact_name": "Bowman and Co", "company_name": "Bowman and Co", "contact_type": "vendor", "email": "willsmith@bowmanfurniture.com", "phone": "+1-925-921-9500"}, "books_connection");
```

## Example 2: Create an invoice with line items from a subform

```
lineItems = List();

for each line in Products
{
  lineItems.add({"item_id": line.item_id, "name": line.name, "rate": line.rate, "quantity": line.quantity});
}

response = zoho.books.createRecord("Invoices", "537903209", {"customer_id": input.Customer_ID, "line_items": lineItems}, "books_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "contact": {
    "contact_id": "1460635000000125001",
    "contact_name": "Bowman and Co",
    "company_name": "Bowman and Co",
    "contact_type": "vendor",
    "email": "willsmith@bowmanfurniture.com",
    "phone": "+1-925-921-9500",
    "status": "active",
    "currency_code": "USD",
    "message": "The contact has been added."
  }
}
```

Failure:
| Cause | Error Code | Response |
|-------|------------|----------|
| Invalid organization ID | 6041 | `This user is not associated with the CompanyID/CompanyName:537XX.` |
