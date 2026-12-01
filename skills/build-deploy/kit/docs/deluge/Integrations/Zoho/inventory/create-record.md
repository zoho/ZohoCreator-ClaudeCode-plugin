# Create Record

Creates a record in a specified module of Zoho Inventory.

**Required Scope:** `ZohoInventory.{module}.CREATE` (e.g., `ZohoInventory.contacts.CREATE`)

## Syntax

```
<response> = zoho.inventory.createRecord(<module>, <org_id>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Inventory with details of the created record. |
| `<module>` | TEXT | Module to create the record in. Allowed values: `Contacts`, `PurchaseOrders`, `Bills`, `SalesOrders`, `CompositeItems`, `Items`, `Invoices`, `Packages` (not in Zoho Creator), `ShipmentOrders` (not in Zoho Creator). |
| `<org_id>` | TEXT | Organization ID of the Zoho Inventory account. |
| `<data_map>` | KEY-VALUE | Field values for the new record. Keys must follow Zoho Inventory API specifications. |
| `<connection>` | TEXT | Zoho Inventory connection name. |

### data_map keys (Contacts module)

| Key | Data type | Mandatory | Description |
|-----|-----------|-----------|-------------|
| `contact_name` | TEXT | Yes | Name of the contact. Max length 200. |
| `company_name` | TEXT | No | Company the contact belongs to. Max length 200. |
| `contact_type` | TEXT | No | `customer` or `vendor`. |
| `currency_id` | TEXT | No | Currency identifier for the contact. |
| `payment_terms` | NUMBER | No | Net payment term in days. |
| `website` | TEXT | No | Contact's website URL. |
| `language_code` | TEXT | No | One of `de`, `en`, `es`, `fr`, `it`, `ja`, `nl`, `pt`, `sv`, `zh`. |
| `billing_address` | KEY-VALUE | No | Billing address details. |
| `shipping_address` | KEY-VALUE | No | Shipping address details. |
| `contact_persons` | LIST | No | List of associated contact persons. |
| `custom_fields` | LIST | No | User-defined custom fields (index 1-10). |
| `notes` | TEXT | No | Payment-related comments. |
| `is_taxable` | BOOLEAN | No | Taxability status. |
| `tax_id` | TEXT | No | Tax group identifier. |

## Example

```deluge
record_value = {"contact_name": "Shawn", "company_name": "Zylker", "contact_type": "customer", "email": "shawn@zylker.com", "phone": "+1 555 123 4567"};
response = zoho.inventory.createRecord("Contacts", "58294049", record_value, "inventory_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "The contact has been added.",
  "contact": {
    "contact_id": "478ab12cd34ef001",
    "contact_name": "Shawn",
    "contact_type": "customer",
    "status": "active",
    "created_time": "2024-03-15T15:51:04+0530"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Incorrect organization ID | `6041` | This user is not associated with the CompanyID/CompanyName. |
| Missing mandatory parameter | `11` | The parameter JSONString is mandatory. |
| Duplicate contact name | `3062` | The customer already exists. Please specify a different name. |
