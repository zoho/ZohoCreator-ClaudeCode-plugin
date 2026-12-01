# Create Record

Creates a record in a specified module of Zoho Billing.

## Syntax

```
<variable> = zoho.billing.create(<module_name>, <org_id>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Billing with details of the created record. |
| `<module_name>` | TEXT | Module where the record will be added. |
| `<org_id>` | TEXT | Organization ID of the Zoho Billing account. |
| `<data_map>` | KEY-VALUE | Field values for the new record. Keys must follow the Zoho Billing API field names. |
| `<connection>` | TEXT | Link name of the Zoho Billing connection. |

## Example 1: Create a Subscription

```deluge
values = {"customer_id": "4592517000000082032", "auto_collect": false, "plan": {"plan_code": "monthly"}};
response = zoho.billing.create("Subscriptions", "66482566", values, "billing_connection");
```

## Example 2: Create a Customer

```deluge
values = {"display_name": "John", "email": "john@zylker.com"};
response = zoho.billing.create("Customers", "66482566", values, "billing_connection");
```

## Response

Success:
```json
{
  "message": "The customer has been added.",
  "code": 0,
  "customer": {
    "customer_id": "115888000000046001",
    "display_name": "John",
    "email": "john@zylker.com",
    "currency_code": "INR",
    "currency_symbol": "Rs.",
    "status": "active",
    "payment_terms": 0,
    "payment_terms_label": "Due On Receipt",
    "created_time": "2024-03-15",
    "billing_address": {},
    "shipping_address": {}
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid customer name | `3013` | Enter valid Customer Name |
