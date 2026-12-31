# Merge Tickets

Merges two or more tickets into a single source ticket in Zoho Desk. Applicable to all Zoho services except Zoho Creator.

**Required scope:** `Desk.tickets.UPDATE`

## Syntax

```
<variable> = zoho.desk.ticket.merge(<orgID>, <ticket_ID>, <param_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgID>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<ticket_ID>` | NUMBER | ID of the source ticket to merge into. |
| `<param_value>` | KEY-VALUE | Merge parameters. See keys below. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## param_value Keys

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `ids` | LIST | Yes | List of ticket IDs to merge into the source ticket. |

## Example

```deluge
response = zoho.desk.ticket.merge(641000001, 168000000000001, {"ids": {168000000000031, 168000000000205}}, "desk_connection");
```

## Response

Success:
```json
{
  "id": "168000000000001",
  "ticketNumber": "684",
  "subject": "Re: [## 677 ##] Test ticket updated",
  "status": "Open",
  "statusType": "Open",
  "departmentId": "168000000000907",
  "channel": "Email",
  "assigneeId": "168000000000005",
  "contactId": "168000000000001",
  "threadCount": "2",
  "createdTime": "2019-02-26T09:56:23.000Z",
  "modifiedTime": "2019-02-28T12:10:14.000Z",
  "isDeleted": false
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Missing `ids` field | `INVALID_DATA` | The data is invalid due to validation restrictions. |
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
| Invalid ticket ID | `FORBIDDEN` | You are not authorized to access this resource. |
