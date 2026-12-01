# Get Organization

Fetches all organizations associated with your Zoho Inventory account.

## Syntax

```
<response> = zoho.inventory.getOrganizations(<connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the list of organizations the user belongs to. |
| `<connection>` | TEXT | Zoho Inventory connection name. |

## Example

```deluge
response = zoho.inventory.getOrganizations("inventory_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "organizations": [
    {
      "organization_id": "67482541",
      "name": "Zylker",
      "contact_name": "Shawn",
      "email": "shawn@zylker.com",
      "country": "India",
      "country_code": "IN",
      "currency_code": "INR",
      "currency_symbol": "₹",
      "time_zone": "Asia/Calcutta",
      "fiscal_year_start_month": 3,
      "plan_name": "FREE",
      "is_org_active": true,
      "is_default_org": true
    }
  ]
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid connection | `57` | You are not authorized to perform this operation. |
