# Update Record

Updates a record in a specified module of Zoho Inventory.

**Required Scope:** `ZohoInventory.{module}.UPDATE` (e.g., `ZohoInventory.items.UPDATE`)

## Syntax

```
<response> = zoho.inventory.updateRecord(<module>, <org_id>, <record_id>, <values_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Inventory with details of the updated record. |
| `<module>` | TEXT | Module containing the record. Allowed values: `Contacts`, `PurchaseOrders`, `Bills`, `SalesOrders`, `CompositeItems`, `Items`, `Invoices`, `Packages` (not in Zoho Creator). |
| `<org_id>` | TEXT | Organization ID of the Zoho Inventory account. |
| `<record_id>` | TEXT | ID of the record to update. |
| `<values_map>` | KEY-VALUE | New field values for the record. Keys must follow Zoho Inventory API specifications. |
| `<connection>` | TEXT | Zoho Inventory connection name. |

### values_map keys (Items module)

| Key | Data type | Mandatory | Description |
|-----|-----------|-----------|-------------|
| `name` | TEXT | Yes | Item name / product identifier. |
| `unit` | TEXT | No | Unit of measurement (e.g., `pcs`, `kg`). |
| `item_type` | TEXT | No | One of `inventory`, `sales`, `purchases`, `sales_and_purchases`. |
| `product_type` | TEXT | No | `goods` or `service`. |
| `rate` | NUMBER | No | Selling price. |
| `purchase_rate` | NUMBER | No | Purchase / acquisition cost. |
| `description` | TEXT | No | Item description. |
| `purchase_description` | TEXT | No | Description for the purchase information. |
| `sku` | TEXT | No | Stock keeping unit identifier. |
| `upc` | NUMBER | No | 12-digit Universal Product Code. |
| `ean` | NUMBER | No | European Article Number. |
| `isbn` | TEXT | No | Book identifier. |
| `part_number` | TEXT | No | Component reference. |
| `reorder_level` | NUMBER | No | Stock threshold for reordering. |
| `vendor_id` | TEXT | No | Preferred supplier ID. |
| `is_taxable` | BOOLEAN | No | Tax applicability flag. |
| `tax_id` | TEXT | No | Associated tax identifier. |
| `custom_fields` | LIST | No | User-defined field values. |

## Example

```deluge
new_values = {"purchase_rate": "850", "rate": "1000", "description": "Wireless earphones with noise cancellation"};
response = zoho.inventory.updateRecord("Items", "58294049", "478ab12cd34ef009", new_values, "inventory_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "Item details have been saved.",
  "item": {
    "item_id": "478ab12cd34ef009",
    "name": "Earphones",
    "unit": "pcs",
    "status": "active",
    "rate": 1000.0,
    "purchase_rate": 850.0,
    "sku": "20"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid record ID | `2006` | This item cannot be edited as it does not exist. |
| Empty values_map | `37` | The HTTP method PUT is not allowed for the requested resource. |
| Duplicate value conflict | `3062` | The customer already exists. Please specify a different name. |
