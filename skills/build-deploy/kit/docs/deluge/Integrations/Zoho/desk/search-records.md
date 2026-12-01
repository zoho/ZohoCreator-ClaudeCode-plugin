# Search Records

Searches for records in a Zoho Desk module based on specified criteria. Supported modules: Tickets, Accounts, Contacts, Articles, Tasks, Products. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `Desk.search.READ`, `Desk.articles.READ`, `Desk.tasks.READ`, `Desk.tickets.READ`, `Desk.settings.READ`, `Desk.contacts.READ`

## Syntax

```
<variable> = zoho.desk.searchRecords(<orgID>, <module_name>, <query>, <fromIndex>, <limit>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgID>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<module_name>` | TEXT | Module to search. Supported values: `"tickets"`, `"accounts"`, `"contacts"`, `"articles"`, `"tasks"`, `"products"`. |
| `<query>` | KEY-VALUE | Search criteria as field-value pairs. Keys correspond to field names in the module. Pass `Map()` to fetch without filters. |
| `<fromIndex>` | NUMBER | Start index for results (0-based). |
| `<limit>` | NUMBER | Number of records to fetch (1–100). |
| `<connection>` | TEXT | Zoho Desk connection name. |

## Example 1

```deluge
response = zoho.desk.searchRecords(641000001, "tickets", {"subject": "Deluge"}, 0, 5, "desk_connection");
```

## Example 2

```deluge
response = zoho.desk.searchRecords(641000001, "tickets", {"subject": "Deluge", "phone": "+919876543210"}, 0, 5, "desk_connection");
```

## Response

Success:
```json
{
  "count": 1,
  "data": [
    {
      "id": "168000000000107",
      "ticketNumber": "687",
      "subject": "Query in Deluge script",
      "status": "Open",
      "statusType": "Open",
      "channel": "Twitter",
      "departmentId": "168000000000907",
      "createdTime": "2019-03-04T07:30:43.000Z",
      "isRead": true
    }
  ]
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
