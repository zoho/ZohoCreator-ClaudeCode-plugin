# Create Related Record

Creates a record in a submodule associated with a parent module record in Zoho Desk. Supported submodule: `timeEntry` (based on tickets or tasks). Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `Desk.tickets.CREATE`, `Desk.tasks.CREATE`

## Syntax

```
<variable> = zoho.desk.createRelatedRecord(<orgId>, <sub_module>, <parent_module>, <record_id>, <record_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Desk. |
| `<orgId>` | NUMBER | Organization ID of the Zoho Desk account. |
| `<sub_module>` | TEXT | Name of the submodule. Supported value: `"timeEntry"`. |
| `<parent_module>` | TEXT | Name of the parent module. Supported values: `"tickets"`, `"tasks"`. |
| `<record_id>` | NUMBER | ID of the parent record. |
| `<record_value>` | KEY-VALUE | Field values for the related record. See keys below. |
| `<connection>` | TEXT | Zoho Desk connection name. |

## record_value Keys (timeEntry)

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `executedTime` | TEXT | Yes | Date and time of the entry in ISO format, e.g. `"2019-02-16T07:38:48.000Z"`. |
| `createdBy` | TEXT | No | ID of the user who created the entry. |
| `hoursSpent` | TEXT | No | Hours spent. |
| `minutesSpent` | TEXT | No | Minutes spent. |
| `secondsSpent` | TEXT | No | Seconds spent. |
| `description` | TEXT | No | Description of the time entry. |
| `requestChargeType` | TEXT | No | Charge type, e.g. `"Customer Service"`. |

## Example

```deluge
response = zoho.desk.createRelatedRecord(641000001, "timeEntry", "tasks", 168000000000043, {"executedTime": "2019-02-16T07:38:48.000Z", "createdBy": "168000000000005"}, "desk_connection");
```

## Response

Success:
```json
{
  "id": "168000000000001",
  "executedTime": "2019-02-16T07:38:48.000Z",
  "hoursSpent": "0",
  "minutesSpent": "0",
  "secondsSpent": "0",
  "totalCost": "0.0",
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
| Record not found | `URL_NOT_FOUND` | The URL you requested could not be found. |
| Missing mandatory field | `INVALID_DATA` | The data is invalid due to validation restrictions. |
