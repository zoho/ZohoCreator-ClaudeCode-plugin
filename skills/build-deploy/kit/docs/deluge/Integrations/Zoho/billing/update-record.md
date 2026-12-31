# Update Record

Updates a record in a specified Zoho Billing module using the record ID.

## Syntax

```
<variable> = zoho.billing.update(<moduleName>, <organization_id>, <record_ID>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Billing with details of the updated record. |
| `<moduleName>` | TEXT | Module where the record will be updated. |
| `<organization_id>` | TEXT | Organization ID of the Zoho Billing account. |
| `<record_ID>` | TEXT | ID of the record to update. |
| `<data_map>` | KEY-VALUE | Field values to update. Keys must follow the Zoho Billing API field names. |
| `<connection>` | TEXT | Link name of the Zoho Billing connection. |

## Example

```deluge
values = {"plan_code": "monthly"};
response = zoho.billing.update("Subscriptions", "66482566", "52849000000170032", values, "billing_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "Subscription has been updated successfully.",
  "subscription": {
    "subscription_id": "115888000000047005",
    "name": "zoho-monthly",
    "status": "live",
    "amount": 1000,
    "interval": 1,
    "interval_unit": "months",
    "currency_code": "INR",
    "currency_symbol": "Rs.",
    "activated_at": "2024-03-15",
    "current_term_starts_at": "2024-03-15",
    "current_term_ends_at": "2024-04-15",
    "next_billing_at": "2024-04-15",
    "last_billing_at": "2024-03-15",
    "auto_collect": false,
    "plan": {
      "plan_code": "monthly",
      "name": "monthly",
      "price": 1000,
      "quantity": 1
    },
    "customer": {
      "customer_id": "115888000000046001",
      "display_name": "Ram",
      "email": "ram.s@zylker.com"
    },
    "product_id": "115888000000037018",
    "product_name": "zoho",
    "updated_time": "2024-03-15T11:06:10+0530"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| No changes in plan / addons | `26005` | The action is not allowed for this profile as there are no changes made in the plan or addons. |
