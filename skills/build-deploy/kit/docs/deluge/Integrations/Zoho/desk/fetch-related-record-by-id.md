# Get Related Record By ID

Retrieves a related record by its ID from a parent module record in Zoho Desk. Supported submodules: `thread` (based on tickets), `timeEntry` (based on tickets, tasks, or agents). Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `Desk.basic.READ`, `Desk.tasks.READ`, `Desk.tickets.READ`, `Desk.settings.READ`

## Syntax

```
<variable> = zoho.desk.getRelatedRecordById(<orgID>, <sub_module>, <sub_recordID>, <parent_module>, <parent_recordID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgID>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<sub_module>` | TEXT | Name of the submodule. Supported values: `"thread"`, `"timeEntry"`. |
| `<sub_recordID>` | NUMBER | ID of the submodule record to fetch. |
| `<parent_module>` | TEXT | Name of the parent module. |
| `<parent_recordID>` | NUMBER | ID of the parent record. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## Example

```deluge
response = zoho.desk.getRelatedRecordById(641000001, "timeEntry", 168000000000065, "tasks", 168000000000043, "desk_connection");
```

## Response

Success:
```json
{
  "id": "168000000000065",
  "executedTime": "2019-01-25T06:28:39.000Z",
  "hoursSpent": "3",
  "minutesSpent": "23",
  "secondsSpent": "21",
  "totalCost": "20.17",
  "agentCostPerHour": "3.0",
  "additionalCost": "10.0",
  "description": "Time Entry description",
  "requestChargeType": "Customer Service",
  "createdBy": "168000000000005",
  "createdTime": "2019-01-24T22:28:23.000Z",
  "departmentId": "168000000000907",
  "parent": {
    "id": "168000000000043",
    "type": "TASKS"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid organization ID | `UNPROCESSABLE_ENTITY` | The value passed for the 'orgId' parameter is invalid. |
| Record not found | `URL_NOT_FOUND` | The URL you requested could not be found. |
| Invalid parent record ID | `INTERNAL_SERVER_ERROR` | An internal server error occurred while performing this operation. |
