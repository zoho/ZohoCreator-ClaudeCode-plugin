# Get Templates from Zoho Books

Fetches all templates from a specified Zoho Books module. Applicable modules: Invoices, Salesorders, RetainerInvoices, Estimates, Purchaseorders, CreditNotes.

## Syntax

```
<variable> = zoho.books.getTemplates(<module_name>, <org_ID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Books. |
| `<module_name>` | TEXT | Zoho Books module from which the templates will be fetched. |
| `<org_ID>` | TEXT | Organization ID of the Zoho Books account. |
| `<connection>` | TEXT | Link name of the Zoho Books connection. |

## Example

```
response = zoho.books.getTemplates("Invoices", "537903209", "books_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "templates": [
    {
      "template_name": "Spreadsheet Template",
      "template_id": "1760000000000108",
      "template_type": "excel"
    },
    {
      "template_name": "Standard Template",
      "template_id": "1760000000000001",
      "template_type": "standard"
    }
  ]
}
```

Failure:
| Cause | Error Code | Response |
|-------|------------|----------|
| Invalid organization ID | 6041 | `This user is not associated with the CompanyID/CompanyName:638XXX318.` |
