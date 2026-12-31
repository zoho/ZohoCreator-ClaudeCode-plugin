# Get Organizations from Zoho Books

Fetches all organizations the authenticated user is associated within Zoho Books.

## Syntax

```
<variable> = zoho.books.getOrganizations(<connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Books. |
| `<connection>` | TEXT | Link name of the Zoho Books connection. |

## Example

```
response = zoho.books.getOrganizations("books_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "message": "success",
  "organizations": [
    {
      "organization_id": "10234695",
      "name": "Zillum",
      "contact_name": "John Smith",
      "email": "johnsmith@zillum.com",
      "is_default_org": false,
      "time_zone": "PST",
      "is_org_active": true,
      "currency_code": "USD",
      "currency_symbol": "$"
    }
  ]
}
```
