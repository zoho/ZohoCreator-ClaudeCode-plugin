# Fetch Record by ID from Zoho Books

Fetches a specific record from a Zoho Books module using the record ID.

## Syntax

```
<variable> = zoho.books.getRecordsByID(<module_name>, <org_ID>, <record_ID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Books. |
| `<module_name>` | TEXT | Zoho Books module from which the record will be fetched. |
| `<org_ID>` | TEXT | Organization ID of the Zoho Books account. |
| `<record_ID>` | TEXT | ID of the record to be fetched. |
| `<connection>` | TEXT | Link name of the Zoho Books connection. |

## Example

```
response = zoho.books.getRecordsByID("Contacts", "537903209", "1460635000000125001", "books_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "contact": {
    "contact_id": "1460635000000125001",
    "contact_name": "Bowman and Co",
    "company_name": "Bowman and Co",
    "contact_type": "customer",
    "status": "active",
    "email": "willsmith@bowmanfurniture.com",
    "phone": "+1-925-921-9500",
    "currency_code": "USD",
    "payment_terms_label": "Due On Receipt",
    "created_time": "2017-02-24T12:31:14+0530",
    "last_modified_time": "2017-02-24T12:31:18+0530"
  }
}
```

Failure:
| Cause | Error Code | Response |
|-------|------------|----------|
| Incorrect record ID | 1002 | `Contact does not exist.` |
| Incorrect organization ID | 6041 | `This user is not associated with the CompanyID/CompanyName:537XX.` |
