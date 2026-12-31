# Get Record by ID

Retrieves a specific record from a Zoho Projects module by its ID. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.tasks.READ`

## Syntax

```
<variable> = zoho.projects.getRecordById(<portal>, <project_id>, <module>, <record_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<portal>` | TEXT / NUMBER | Name or ID of the portal. |
| `<project_id>` | NUMBER | ID of the project. |
| `<module>` | TEXT | Module to fetch from. Allowed values: `milestones`, `tasks`, `bugs`. |
| `<record_id>` | NUMBER | ID of the record to retrieve. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## Example

```deluge
response = zoho.projects.getRecordById("zylker", 548000000047771, "tasks", 548000000047019, "projects");
```

## Response

Success:
```json
{
  "tasks": [
    {
      "id": 548000000047019,
      "name": "Draft Documents",
      "priority": "High",
      "percent_complete": "0",
      "created_time": "08-20-2019",
      "status": {
        "name": "Open",
        "type": "open"
      },
      "tasklist": {
        "name": "General",
        "id": "548000000047003"
      }
    }
  ]
}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Invalid project ID or record ID | 6404 | `{"error": {"code": 6404, "message": "Resource Not Found"}}` |
| Invalid portal name | 6504 | `{"error": {"code": 6504, "message": "Domain Not Available"}}` |
| Invalid portal ID | 6500 | `{"error": {"code": 6500, "message": "General Error"}}` |
