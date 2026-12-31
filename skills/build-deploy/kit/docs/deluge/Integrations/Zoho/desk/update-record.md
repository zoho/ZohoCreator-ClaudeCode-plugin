# Update Record

Updates a record in a specified Zoho Desk module. Supported modules: Tickets, Contacts, Accounts, Tasks, Products, Contracts. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `Desk.tickets.UPDATE`, `Desk.tasks.UPDATE`, `Desk.contacts.UPDATE`

## Syntax

```
<variable> = zoho.desk.update(<orgId>, <module_name>, <record_id>, <record_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgId>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<module_name>` | TEXT | Module containing the record. Supported values: `"tickets"`, `"contacts"`, `"accounts"`, `"tasks"`, `"products"`, `"contracts"`. |
| `<record_id>` | NUMBER | ID of the record to update. |
| `<record_value>` | KEY-VALUE | Updated field values. Keys vary by module — refer to the Zoho Desk API for field names. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## Example

```deluge
response = zoho.desk.update(641000001, "tickets", 168000000000001, {"subject": "Updated ticket subject", "email": "john@zylker.com", "phone": "+919876543210"}, "desk_connection");
```

## Response

Success:
```json
{
  "id": "168000000000001",
  "ticketNumber": "118",
  "subject": "Updated ticket subject",
  "status": "Open",
  "statusType": "Open",
  "departmentId": "168000000000044",
  "contactId": "168000000000005",
  "email": "john@zylker.com",
  "phone": "+919876543210",
  "channel": "Phone",
  "createdTime": "2018-10-15T07:18:01.000Z",
  "modifiedTime": "2018-10-19T06:36:59.000Z",
  "isDeleted": false
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
| Invalid record ID | `FORBIDDEN` | You are not authorized to access this resource. |
