# Get Records By ID

Fetches a specific record from the specified module of Zoho Inventory using the record ID.

**Required Scope:** `ZohoInventory.{module}.READ` (e.g., `ZohoInventory.items.READ`)

## Syntax

```
<response> = zoho.inventory.getRecordsByID(<module>, <org_id>, <record_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Inventory with details of the fetched record. |
| `<module>` | TEXT | Module containing the record. Allowed values: `Contacts`, `PurchaseOrders`, `Bills`, `SalesOrders`, `CompositeItems`, `Items`, `Invoices`, `Packages` (not in Zoho Creator), `ShipmentOrders` (not in Zoho Creator). |
| `<org_id>` | TEXT | Organization ID of the Zoho Inventory account. |
| `<record_id>` | TEXT | ID of the record to fetch. |
| `<connection>` | TEXT | Zoho Inventory connection name. |

## Example

```deluge
response = zoho.inventory.getRecordsByID("Items", "58294049", "478ab12cd34ef009", "inventory_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "item": {
    "item_id": "478ab12cd34ef009",
    "name": "Earphones",
    "unit": "pcs",
    "product_type": "goods",
    "item_type": "inventory",
    "status": "active",
    "rate": 800.0,
    "purchase_rate": 850.0,
    "stock_on_hand": 0.0,
    "available_stock": 0.0,
    "sku": "20",
    "package_details": {
      "weight_unit": "kg",
      "dimension_unit": "cm"
    }
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid record ID | `1002` | Sorry! The item you are looking for is not available! |
| Invalid organization ID | `6041` | This user is not associated with the CompanyID/CompanyName. |
