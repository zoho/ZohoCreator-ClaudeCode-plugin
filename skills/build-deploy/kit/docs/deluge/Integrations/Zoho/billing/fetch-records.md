# Fetch Records

Fetches records from a specified module in Zoho Billing using the "List All" operation.

## Syntax

```
<variable> = zoho.billing.getList(<moduleName>, <organization_ID>, <per_page>, <page>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Billing with the list of fetched records. |
| `<moduleName>` | TEXT | Module from which records will be fetched. |
| `<organization_ID>` | TEXT | Organization ID of the Zoho Billing account. |
| `<per_page>` | NUMBER | Maximum number of records to fetch per page. |
| `<page>` | NUMBER | Page number to fetch records from. |
| `<connection>` | TEXT | Link name of the Zoho Billing connection. |

## Example

```deluge
response = zoho.billing.getList("Customers", "66482566", 2, 1, "billing_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "customers": [
    {
      "customer_id": "4592517000000082032",
      "customer_name": "Portia",
      "display_name": "Portia",
      "first_name": "Neville",
      "last_name": "Longbottom",
      "email": "portia@zylker.com",
      "phone": "9999999998",
      "company_name": "Zylker",
      "currency_code": "USD",
      "currency_symbol": "$",
      "status": "active",
      "payment_terms": 0,
      "payment_terms_label": "Due on Receipt",
      "outstanding_receivable_amount": 0.0,
      "unused_credits": 0.0,
      "created_time": "2024-03-15T04:37:27-0400",
      "updated_time": "2024-03-15T06:26:44-0400",
      "created_by": "Megan V"
    }
  ],
  "page_context": {
    "page": 1,
    "per_page": 2,
    "has_more_page": false,
    "sort_column": "customer_id",
    "sort_order": "A"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid module / URL | `5` | Invalid URL passed |
