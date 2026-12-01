# Move Ticket

Moves a ticket to a specified department in Zoho Desk. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `Desk.tickets.UPDATE`

## Syntax

```
<variable> = zoho.desk.ticket.move(<orgID>, <ticket_ID>, <department_ID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgID>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<ticket_ID>` | NUMBER | ID of the ticket to move. |
| `<department_ID>` | NUMBER | ID of the destination department. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## Example

```deluge
response = zoho.desk.ticket.move(641000001, 168000000000001, 168000000000044, "desk_connection");
```

## Response

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
| Invalid ticket ID | `FORBIDDEN` | You are not authorized to access this resource. |
| Invalid department ID | `INTERNAL_SERVER_ERROR` | An internal server error occurred while performing this operation. |
