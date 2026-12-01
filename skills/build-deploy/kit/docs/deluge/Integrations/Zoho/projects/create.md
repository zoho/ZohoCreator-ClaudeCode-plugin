# Create Record

Creates a new record in a specified Zoho Projects module. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.tasks.CREATE`

## Syntax

```
<variable> = zoho.projects.create(<portal>, <project_id>, <module>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<portal>` | TEXT / NUMBER | Name or ID of the portal. |
| `<project_id>` | NUMBER | ID of the project. |
| `<module>` | TEXT | Module in which to create the record. Allowed values: `milestones`, `taskLists`, `tasks`, `bugs`, `comments`, `logs`. |
| `<data_map>` | KEY-VALUE | Record field values. Keys depend on the selected module. See keys for the tasks module below. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## data_map Keys (tasks module)

| Key | Type | Mandatory | Description |
|-----|------|----------|-------------|
| `name` | TEXT | Yes | Task name. |
| `tasklist_id` | NUMBER | No | ID of the tasklist to place the task in. |
| `start_date` | TEXT (MM-DD-YYYY) | No | Task start date. |
| `end_date` | TEXT (MM-DD-YYYY) | No | Task end date. Requires `start_date`. |
| `priority` | TEXT | No | Allowed values: `None`, `Low`, `Medium`, `High`. |
| `description` | TEXT | No | Task description. |
| `person_responsible` | NUMBER | No | User ID of the task owner. |
| `duration` | NUMBER | No | Duration length. |
| `duration_type` | TEXT | No | Allowed values: `days`, `hrs`. |
| `percent_complete` | NUMBER | No | Completion percentage (10–100). |

## Example

```deluge
response = zoho.projects.create("zylker", 548000000047771, "tasks", {"name": "Document Review"}, "projects");
```

## Response

Success:
```json
{
  "tasks": [
    {
      "id": 548000000047011,
      "name": "Document Review",
      "priority": "None",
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
| Invalid project ID | 6404 | `{"error": {"code": 6404, "message": "Resource Not Found"}}` |
| Invalid portal name | 6504 | `{"error": {"code": 6504, "message": "Domain Not Available"}}` |
| Invalid portal ID | 6500 | `{"error": {"code": 6500, "message": "General Error"}}` |
| Missing mandatory field | 6831 | `{"error": {"code": 6831, "message": "Input Parameter Missing"}}` |
