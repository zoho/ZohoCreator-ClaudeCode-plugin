# Associate Logs

Creates a time log and associates it with a specified record in Zoho Projects. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.timesheets.CREATE`

## Syntax

```
<variable> = zoho.projects.associateLogs(<portal>, <project_id>, <module>, <record_id>, <values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<portal>` | TEXT / NUMBER | Name or ID of the portal. |
| `<project_id>` | NUMBER | ID of the project. |
| `<module>` | TEXT | Module to log time against. Allowed values: `tasks`, `bugs`. |
| `<record_id>` | NUMBER | ID of the record to associate the time log with. |
| `<values>` | KEY-VALUE | Time log field values. See keys below. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## values Keys

| Key | Type | Mandatory | Description |
|-----|------|----------|-------------|
| `date` | TEXT (MM-DD-YYYY) | Yes | Date of the time log. |
| `bill_status` | TEXT | Yes | Billing status. Allowed values: `Billable`, `Non Billable`. |
| `hours` | TEXT (hh:mm) | Yes | Duration logged, e.g. `01:11`. |
| `owner` | NUMBER | No | User ID of the log owner. |
| `notes` | TEXT | No | Notes for the time log. |
| `cost_per_hour` | NUMBER | No | Hourly rate for cost calculation. |

## Example

```deluge
response = zoho.projects.associateLogs("zylker", 548000000047771, "tasks", 548000000047885, {"date": '08-12-2019', "bill_status": "Billable", "hours": "01:11"}, "projects");
```

## Response

Success:
```json
{
  "timelogs": {
    "tasklogs": [
      {
        "hours": 1,
        "minutes": 11,
        "total_minutes": 71,
        "owner_name": "Shawn",
        "bill_status": "Billable",
        "log_date": "08-12-2019",
        "id": 548000000047001,
        "id_string": "548000000047001",
        "task": {
          "name": "task 1",
          "id": 548000000047885
        }
      }
    ]
  }
}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Invalid record ID | 6404 | `{"error": {"code": 6404, "message": "Resource Not Found"}}` |
| Invalid portal name | 6504 | `{"error": {"code": 6504, "message": "Domain Not Available"}}` |
| Invalid portal ID | 6500 | `{"error": {"code": 6500, "message": "General Error"}}` |
| Missing mandatory field | 400 | `{"error": {"status_code": 400, "details": {"message": "Input Parameter Missing", "field_name": "hours"}, "title": "INPUT_PARAMETER_MISSING"}}` |
| Invalid date format | 6832 | `{"error": {"code": 6832, "message": "Input Parameter Does not Match the Pattern Specified"}}` |
| Logging time for closed task | 6403 | `{"error": {"code": 6403, "message": "Time cannot be logged for closed tasks"}}` |
