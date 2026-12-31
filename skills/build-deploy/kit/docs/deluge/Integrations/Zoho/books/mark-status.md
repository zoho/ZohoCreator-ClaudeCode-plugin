# Mark Status in Zoho Books

Changes the status of a record in a Zoho Books module. Supported modules: Estimates, Invoices.

## Syntax

```
<variable> = zoho.books.markStatus(<module_name>, <org_ID>, <record_ID>, <status>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Books. |
| `<module_name>` | TEXT | Zoho Books module where the status will be changed. Allowed modules: Estimates, Invoices. |
| `<org_ID>` | TEXT | Organization ID of the Zoho Books account. |
| `<record_ID>` | TEXT | ID of the record whose status will be changed. |
| `<status>` | TEXT | Status value to set. Allowed values — Estimates: `accepted`, `declined`, `sent`; Invoices: `void`, `sent`. |
| `<connection>` | TEXT | Link name of the Zoho Books connection. |

## Example 1: Mark an invoice as sent

```
response = zoho.books.markStatus("Invoices", "537903209", "1760000000000180", "sent", "books_connection");
```

## Example 2: Mark an estimate dynamically based on date

```
dynamic_value = "sent";
estimate_date = '24-12-2018';

if(zoho.currentdate > estimate_date.addMonth(3))
{
    dynamic_value = "declined";
}
response = zoho.books.markStatus("Estimates", "537903209", "1760000000000180", dynamic_value, "books_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "Estimate status has been changed to Accepted."
}
```

Failure:
| Cause | Error Code | Response |
|-------|------------|----------|
| Invalid organization ID | 6041 | `This user is not associated with the CompanyID/CompanyName:638XXX318.` |
| Invalid record ID | 5 | `Invalid URL Passed` |
| Unallowed status value | -1 | `Resource does not exist.` |
