# Update Related Record

Updates a related record in a submodule associated with a parent module record in Zoho Desk. Supported submodule: `timeEntry` (based on tickets or tasks). Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `Desk.tickets.UPDATE`, `Desk.tasks.UPDATE`

## Syntax

```
<variable> = zoho.desk.updateRelatedRecord(<orgID>, <sub_module>, <sub_recordID>, <parent_module>, <parent_recordID>, <record_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgID>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<sub_module>` | TEXT | Name of the submodule. Supported value: `"timeEntry"`. |
| `<sub_recordID>` | NUMBER | ID of the related record to update. |
| `<parent_module>` | TEXT | Name of the parent module. Supported values: `"tickets"`, `"tasks"`. |
| `<parent_recordID>` | NUMBER | ID of the parent record. |
| `<record_value>` | KEY-VALUE | Updated field values. See keys below. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## record_value Keys (timeEntry)

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `executedTime` | TEXT | No | Date and time of the entry in ISO format, e.g. `"2019-02-16T07:38:48.000Z"`. |
| `hoursSpent` | TEXT | No | Hours spent. |
| `minutesSpent` | TEXT | No | Minutes spent. |
| `secondsSpent` | TEXT | No | Seconds spent. |
| `description` | TEXT | No | Description of the time entry. |
| `requestChargeType` | TEXT | No | Charge type, e.g. `"Customer Service"`. |
| `additionalCost` | TEXT | No | Additional cost. |

## Example

```deluge
response = zoho.desk.updateRelatedRecord(641000001, "timeEntry", 168000000000065, "tasks", 168000000000043, {"hoursSpent": "4", "executedTime": "2019-02-16T07:38:48.000Z"}, "desk_connection");
```

## Response

Success:
```json
{
  "id": "168000000000001",
  "executedTime": "2019-02-16T07:38:48.000Z",
  "hoursSpent": "4",
  "minutesSpent": "23",
  "secondsSpent": "21",
  "totalCost": "23.17",
  "agentCostPerHour": "3.0",
  "additionalCost": "10.0",
  "description": "Time Entry description",
  "requestChargeType": "Customer Service",
  "createdBy": "168000000000005",
  "createdTime": "2019-02-26T04:19:24.000Z",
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
| Invalid record ID | `INTERNAL_SERVER_ERROR` | An internal server error occurred while performing this operation. |
| Invalid parent record ID | `URL_NOT_FOUND` | The URL you requested could not be found. |
