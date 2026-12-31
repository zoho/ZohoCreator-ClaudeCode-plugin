# Fetch Record By ID

Fetches a specific record from a Zoho Billing module using the record ID.

## Syntax

```
<variable> = zoho.billing.retrieve(<module_name>, <org_ID>, <record_ID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Billing with details of the fetched record. |
| `<module_name>` | TEXT | Module from which the record will be fetched. |
| `<org_ID>` | TEXT | Organization ID of the Zoho Billing account. |
| `<record_ID>` | TEXT | ID of the record to fetch. |
| `<connection>` | TEXT | Link name of the Zoho Billing connection. |

## Example

```deluge
response = zoho.billing.retrieve("hostedpages", "10982991", "1687000000116001", "billing_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "status": "fresh",
  "hostedpage_id": "2-1a76024dc81f1bb6dd4a78d3a5c6f2b16cf56ec5a5b67151097ba494318be79b8a3668c64f1e146cd07b01e06e3e282a",
  "action": "new_subscription",
  "expiring_time": "2024-03-15T11:53:07+0530",
  "created_time": "2024-03-15T10:53:07+0530",
  "url": "https://billing.zoho.com/hostedpage/2-1a76024dc81f1bb6dd4a78d3a5c6f2b16cf56ec5a5b67151097ba494318be79b8a3668c64f1e146cd07b01e06e3e282a/checkout",
  "custom_fields": "[]"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid record ID | `107401` | Please specify a valid hosted page. |
