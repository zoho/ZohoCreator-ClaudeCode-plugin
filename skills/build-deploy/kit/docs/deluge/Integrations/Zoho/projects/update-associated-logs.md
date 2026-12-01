# Update Associated Logs

Updates a time log associated with a specified record in Zoho Projects. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.timesheets.UPDATE`

## Syntax

```
<variable> = zoho.projects.updateAssociateLogs(<portal>, <project_id>, <log_record_id>, <module>, <record_id>, <values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<portal>` | TEXT / NUMBER | Name or ID of the portal. |
| `<project_id>` | NUMBER | ID of the project. |
| `<log_record_id>` | NUMBER | Record ID of the time log to update. |
| `<module>` | TEXT | Module containing the record. Allowed values: `tasks`, `bugs`. |
| `<record_id>` | NUMBER | ID of the record the time log is associated with. |
| `<values>` | KEY-VALUE | Updated time log field values. See keys below. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## values Keys

| Key | Type | Mandatory | Description |
|-----|------|----------|-------------|
| `date` | TEXT (MM-DD-YYYY) | Yes | Date of the time log. |
| `bill_status` | TEXT | Yes | Billing status. Allowed values: `Billable`, `Non Billable`. |
| `hours` | TEXT (hh:mm) | Yes | Duration logged, e.g. `01:15`. |
| `owner` | NUMBER | No | User ID of the log owner. |
| `notes` | TEXT | No | Notes for the time log. |
| `cost_per_hour` | NUMBER | No | Hourly rate for cost calculation. |

## Example

```deluge
response = zoho.projects.updateAssociateLogs("zylker", 548000000047771, 548000000047001, "tasks", 548000000047885, {"date": '07-11-2019', "bill_status": "Non Billable", "hours": "01:15"}, "projects");
```

## Response

Success:
```json
{
  "timelogs": {
    "tasklogs": [
      {
        "hours": 1,
        "minutes": 15,
        "total_minutes": 75,
        "owner_name": "Shawn",
        "bill_status": "Non Billable",
        "log_date": "07-11-2019",
        "id": 548000000047001,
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
| Invalid project ID or log record ID | 6404 | `{"error": {"code": 6404, "message": "Resource Not Found"}}` |
| Invalid portal name | 6504 | `{"error": {"code": 6504, "message": "Domain Not Available"}}` |
| Invalid portal ID | 6500 | `{"error": {"code": 6500, "message": "General Error"}}` |
