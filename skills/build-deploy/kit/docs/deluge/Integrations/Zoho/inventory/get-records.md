# Get Records

Fetches records from a specified module in Zoho Inventory. Optionally filter records using search criteria.

**Required Scope:** `ZohoInventory.{module}.READ` (e.g., `ZohoInventory.invoices.READ`)

## Syntax

```
<response> = zoho.inventory.getRecords(<module>, <org_id>, <criteria_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Inventory with the list of fetched records. |
| `<module>` | TEXT | Module to fetch records from. Allowed values: `Contacts`, `PurchaseOrders`, `Bills`, `SalesOrders`, `CompositeItems`, `Items`, `Invoices`, `Packages` (not in Zoho Creator). |
| `<org_id>` | TEXT | Organization ID of the Zoho Inventory account. |
| `<criteria_map>` | KEY-VALUE | Search criteria as key-value pairs per Zoho Inventory API. Pass `{"":""}` to skip filtering. |
| `<connection>` | TEXT | Zoho Inventory connection name. |

### criteria_map keys (Invoices module)

| Key | Data type | Mandatory | Description |
|-----|-----------|-----------|-------------|
| `invoice_number` | TEXT | No | Filter by unique invoice number. |
| `reference_number` | TEXT | No | Filter by reference number. |
| `customer_id` | TEXT | No | Filter by customer ID. |
| `customer_name` | TEXT | No | Filter by customer name. |
| `email` | TEXT | No | Filter by customer email. |
| `status` | TEXT | No | One of `sent`, `draft`, `overdue`, `paid`, `void`, `unpaid`, `partially_paid`, `viewed`. |
| `date` | TEXT | No | Filter by invoice date in `'yyyy-MM-dd'` format. |
| `due_date` | TEXT | No | Filter by due date in `'yyyy-MM-dd'` format. |
| `total` | NUMBER | No | Filter by total invoice amount. |
| `balance` | NUMBER | No | Filter by unpaid amount. |
| `item_id` | TEXT | No | Filter by item ID. |
| `item_name` | TEXT | No | Filter by item name. |
| `filter_by` | TEXT | No | Filter by status or payment expected date. |
| `search_text` | TEXT | No | Search by invoice number, PO, or customer name. |
| `sort_column` | TEXT | No | Column to sort results by. |
| `page` | NUMBER | No | Page number for pagination. |
| `per_page` | NUMBER | No | Records per page. Default 200. |

## Example 1: Fetch all records

```deluge
response = zoho.inventory.getRecords("invoices", "58294049", {"":""}, "inventory_connection");
```

## Example 2: Fetch with criteria

```deluge
response = zoho.inventory.getRecords("invoices", "58294049", {"customer_name": "Kate", "status": "draft"}, "inventory_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "invoices": [
    {
      "invoice_id": "4787ab12cd34ef9051",
      "customer_name": "Kate",
      "customer_id": "4787ab12cd34ef8022",
      "status": "draft",
      "invoice_number": "INV-000002",
      "date": "2024-03-15",
      "due_date": "2024-03-15",
      "currency_code": "INR",
      "total": 1850.0,
      "balance": 1850.0,
      "created_time": "2024-03-15T17:15:03+0530"
    }
  ],
  "page_context": {
    "page": 1,
    "per_page": 200,
    "has_more_page": false,
    "sort_column": "created_time",
    "sort_order": "D"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `6041` | This user is not associated with the CompanyID/CompanyName. |
