# Get Records

Retrieves records from a specified Zoho Desk module with support for pagination and query parameters. Supported modules: Agents, Departments, Tickets, Contacts, Accounts, Tasks, Products, Contracts. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `Desk.basic.READ`, `Desk.tasks.READ`, `Desk.tickets.READ`, `Desk.settings.READ`, `Desk.contacts.READ`

## Syntax

```
<variable> = zoho.desk.getRecords(<orgId>, <module_name>, <fromIndex>, <limit>, <query_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgId>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<module_name>` | TEXT | Module to fetch records from. Supported values: `"agents"`, `"departments"`, `"tickets"`, `"contacts"`, `"accounts"`, `"tasks"`, `"products"`, `"contracts"`. |
| `<fromIndex>` | NUMBER | Starting index for fetched records. Default is 1. |
| `<limit>` | NUMBER | Number of records to fetch. Default is 10. |
| `<query_value>` | KEY-VALUE | Query parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## Example

```deluge
response = zoho.desk.getRecords(641000001, "contacts", 1, 10, Map(), "desk_connection");
```

## Response

Success:
```json
{
  "data": [
    {
      "id": "168000000000001",
      "firstName": "John",
      "lastName": "Smith",
      "email": "john@zylker.com",
      "phone": "+919876543210",
      "ownerId": "168000000000005",
      "accountId": "168000000000097"
    }
  ]
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
| Record not found | `URL_NOT_FOUND` | The URL you requested could not be found. |
