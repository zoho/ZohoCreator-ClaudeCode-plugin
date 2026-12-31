# Update Record

Updates a specified record with new values in Zoho Projects. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.tasks.UPDATE` (tasks); `ZohoProjects.timesheets.UPDATE` (logs)

## Syntax

```
<variable> = zoho.projects.update(<portal>, <project_id>, <module>, <record_id>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<portal>` | TEXT / NUMBER | Name or ID of the portal. |
| `<project_id>` | NUMBER | ID of the project. |
| `<module>` | TEXT | Module containing the record. Allowed values: `milestones`, `taskLists`, `tasks`, `bugs`, `logs`. |
| `<record_id>` | NUMBER | ID of the record to update. |
| `<data_map>` | KEY-VALUE | Updated field values. Keys depend on the selected module. See keys for the tasks module below. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## data_map Keys (tasks module)

| Key | Type | Mandatory | Description |
|-----|------|----------|-------------|
| `name` | TEXT | No | Task name. |
| `start_date` | TEXT (MM-DD-YYYY) | No | Task start date. |
| `end_date` | TEXT (MM-DD-YYYY) | No | Task end date. Requires `start_date`. |
| `priority` | TEXT | No | Allowed values: `None`, `Low`, `Medium`, `High`. |
| `percent_complete` | NUMBER | No | Completion percentage (10–100). |
| `description` | TEXT | No | Task description. |
| `person_responsible` | NUMBER | No | User ID of the task owner. Pass `0` to unassign. |
| `duration` | NUMBER | No | Task duration. |
| `duration_type` | TEXT | No | Allowed values: `days`, `hrs`. |
| `custom_status` | NUMBER | No | Custom status ID. |
| `custom_fields` | KEY-VALUE | No | Custom field values, e.g. `{"UDF_CHAR1": "value"}`. |

## Example 1: Update task priority

```deluge
response = zoho.projects.update("zylker", 548000000047771, "tasks", 548000000047019, {"priority": "High"}, "projects");
```

## Example 2: Update a custom field in the bugs module

```deluge
response = zoho.projects.update("zylker", 548000000047781, "bugs", 548000000047159, {"NCHAR1": "Software development"}, "projects");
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
      "status": {
        "name": "Open",
        "type": "open"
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
