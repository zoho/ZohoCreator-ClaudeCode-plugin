# Split Ticket

Splits a reply thread from an existing ticket into a new ticket in Zoho Desk. Use `zoho.desk.getRelatedRecords` with submodule `"threads"` and parent module `"tickets"` to retrieve the thread ID. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `Desk.tickets.CREATE`

## Syntax

```
<variable> = zoho.desk.ticket.split(<orgID>, <ticket_ID>, <thread_ID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk representing the new ticket created. |
| `<orgID>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<ticket_ID>` | NUMBER | ID of the ticket from which the thread will be split. |
| `<thread_ID>` | NUMBER | ID of the thread to split as a new ticket. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## Example

```deluge
response = zoho.desk.ticket.split(641000001, 168000000000001, 168000000000009, "desk_connection");
```

## Response

Success:
```json
{
  "id": "168000000000002",
  "ticketNumber": "685",
  "subject": "Re: [## 677 ##] Ticket Updated",
  "status": "Open",
  "statusType": "Open",
  "departmentId": "168000000000907",
  "channel": "Email",
  "contactId": "168000000000001",
  "threadCount": "1",
  "createdTime": "2019-02-26T10:37:50.000Z",
  "isDeleted": false
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
| Invalid ticket or thread ID | `FORBIDDEN` | You are not authorized to access this resource. |
