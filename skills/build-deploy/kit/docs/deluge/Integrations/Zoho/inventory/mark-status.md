# Mark Status

Changes the status field of a record in a specified Zoho Inventory module to one of the allowed values.

**Required Scope:** `ZohoInventory.{module}.UPDATE` (e.g., `ZohoInventory.salesorders.UPDATE`)

## Syntax

```
<response> = zoho.inventory.markStatus(<module>, <org_id>, <record_id>, <status>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the status of the executed task. |
| `<module>` | TEXT | Module containing the record. Allowed values: `SalesOrders`, `ShipmentOrders`. |
| `<org_id>` | TEXT | Organization ID of the Zoho Inventory account. |
| `<record_id>` | TEXT | ID of the record whose status needs to be changed. |
| `<status>` | TEXT | Status value to set. Allowed values: `void` for `SalesOrders`, `delivered` for `ShipmentOrders`. |
| `<connection>` | TEXT | Zoho Inventory connection name. |

## Example

```deluge
response = zoho.inventory.markStatus("SalesOrders", "59384343", "528ab12cd34ef043", "void", "inventory_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "The status of the Sales order has been changed to Void.",
  "data": {}
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `6041` | This user is not associated with the CompanyID/CompanyName. |
| Invalid record ID | `1002` | Sales Order does not exist. |
| Unallowed status value | `5` | Invalid URL Passed. |
