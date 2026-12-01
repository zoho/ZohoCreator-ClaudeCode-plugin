# Get Related Records

Retrieves records from a submodule related to a parent module record in Zoho Desk. Supported submodules: `tickets`, `tasks`, `timeEntry`, `comments`, `thread`. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `Desk.basic.READ`, `Desk.tasks.READ`, `Desk.tickets.READ`, `Desk.settings.READ`, `Desk.contacts.READ`

## Syntax

```
<variable> = zoho.desk.getRelatedRecords(<orgID>, <sub_module>, <parent_module>, <record_ID>, <fromIndex>, <limit>, <query_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgID>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<sub_module>` | TEXT | Name of the submodule. Supported values: `"tickets"`, `"tasks"`, `"timeEntry"`, `"comments"`, `"thread"`. |
| `<parent_module>` | TEXT | Name of the parent module. |
| `<record_ID>` | NUMBER | ID of the parent record. |
| `<fromIndex>` | NUMBER | Starting index for fetched records. |
| `<limit>` | NUMBER | Number of records to fetch. |
| `<query_value>` | KEY-VALUE | Query parameters. Pass `Map()` if not used. See keys below. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## query_value Keys

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `orderBy` | TEXT | No | Sort order. Allowed values: `"ASC"`, `"DESC"`. |

## Example 1

```deluge
response = zoho.desk.getRelatedRecords(641000001, "tickets", "contacts", 168000000000043, 1, 10, Map(), "desk_connection");
```

## Example 2

```deluge
response = zoho.desk.getRelatedRecords(641000001, "timeEntry", "tasks", 168000000000043, 1, 3, {"orderBy": "DESC"}, "desk_connection");
```

## Response

Success:
```json
{
  "data": [
    {
      "id": "168000000000001",
      "ticketNumber": "677",
      "subject": "Ticket subject",
      "status": "Open",
      "statusType": "Open",
      "email": "john@zylker.com",
      "phone": "+919876543210",
      "channel": "Phone",
      "createdTime": "2019-01-24T12:48:23.000Z",
      "departmentId": "168000000000044",
      "contactId": "168000000000005"
    }
  ]
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
| Record not found | `URL_NOT_FOUND` | The URL you requested could not be found. |
