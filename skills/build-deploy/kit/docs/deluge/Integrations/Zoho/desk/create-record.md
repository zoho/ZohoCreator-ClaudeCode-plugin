# Create Record

Creates a record in a specified Zoho Desk module. Supported modules: Tickets, Contacts, Accounts, Tasks, Products, Contracts. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `Desk.tasks.CREATE`, `Desk.tickets.CREATE`, `Desk.contacts.CREATE`, `Desk.settings.CREATE`

## Syntax

```
<variable> = zoho.desk.create(<orgId>, <module_name>, <record_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgId>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<module_name>` | TEXT | Module in which to create the record. Supported values: `"tickets"`, `"contacts"`, `"accounts"`, `"tasks"`, `"products"`, `"contracts"`. |
| `<record_value>` | KEY-VALUE | Field values for the record. Keys vary by module — refer to the Zoho Desk API for module-specific mandatory fields. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## Example

```deluge
response = zoho.desk.create(641000001, "tickets", {"subject": "New support ticket", "departmentId": "168000000000044", "contactId": "168000000000005"}, "desk_connection");
```

## Response

Success:
```json
{
  "id": "168000000000001",
  "ticketNumber": "119",
  "subject": "New support ticket",
  "status": "Open",
  "statusType": "Open",
  "departmentId": "168000000000044",
  "contactId": "168000000000005",
  "channel": "Phone",
  "createdTime": "2018-10-19T06:34:43.000Z",
  "isDeleted": false
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
| Record not found | `URL_NOT_FOUND` | The URL you requested could not be found. |
| Missing mandatory field | `INVALID_DATA` | The data is invalid due to validation restrictions. |
