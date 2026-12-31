# Fetch Records from Zoho Books

Fetches records from a specified Zoho Books module, with optional filtering.

## Syntax

```
<variable> = zoho.books.getRecords(<module_name>, <org_ID>, <search>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Books. |
| `<module_name>` | TEXT | Zoho Books module from which the records will be fetched. |
| `<org_ID>` | TEXT | Organization ID of the Zoho Books account. |
| `<search>` | KEY-VALUE or TEXT | Filter criteria. As KEY-VALUE: query parameter names as keys with their values. As TEXT: query parameters in `key=value` format, multiple criteria separated by `&`. Pass an empty string or empty map to fetch all records. |
| `<connection>` | TEXT | Link name of the Zoho Books connection. |

## Example 1: Fetch records using a KEY-VALUE search parameter

```
response = zoho.books.getRecords("Contacts", "537903209", {"contact_name": "Will"}, "books_connection");
```

## Example 2: Fetch records using a TEXT search parameter

```
encoded_name = encodeUrl("Shawn Smith");
response = zoho.books.getRecords("Estimates", "537903209", "contact_name=" + encoded_name + "&total_greater_than=20000", "books_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "contacts": [
    {
      "contact_id": "1460635000000050023",
      "contact_name": "Will Smith",
      "contact_type": "customer",
      "status": "active",
      "email": "will@example.com",
      "currency_code": "USD",
      "created_time": "2018-12-11T15:45:00+0530"
    }
  ],
  "page_context": {
    "page": 1,
    "per_page": 200,
    "has_more_page": false
  }
}
```

Failure:
| Cause | Error Code | Response |
|-------|------------|----------|
| Invalid organization ID | 6041 | `This user is not associated with the CompanyID/CompanyName:63XX.` |
| Invalid search parameter | 2 | `Invalid value passed for filter_by` |
