# Get Records

Retrieves records from a specified module in Zoho Projects. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.tasks.READ` (tasks, milestones, bugs, comments); `ZohoProjects.timesheets.READ` (logs)

## Syntax

```
<variable> = zoho.projects.getRecords(<portal>, <project_id>, <module>, <dataMap/index>, <range>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<portal>` | TEXT / NUMBER | Name or ID of the portal. |
| `<project_id>` | NUMBER | ID of the project. |
| `<module>` | TEXT | Module to fetch from. Allowed values: `milestones`, `taskLists`, `tasks`, `bugs`, `logs`, `comments`. |
| `<dataMap/index>` | NUMBER / KEY-VALUE | Start index (NUMBER) or a filter criteria map (KEY-VALUE). Pass `0` to skip. For comments, specify `taskid` or `bugid` in the map. |
| `<range>` | NUMBER | Number of records to fetch. Pass `0` to skip. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## Examples

### Example 1: Fetch all tasks

```deluge
response = zoho.projects.getRecords("zylker", 548000000047771, "tasks", 0, 0, "projects");
```

### Example 2: Fetch high-priority tasks

```deluge
response = zoho.projects.getRecords("zylker", 548000000047771, "tasks", {"priority": "high"}, 0, "projects");
```

### Example 3: Fetch three tasks from index 5

```deluge
response = zoho.projects.getRecords("zylker", 548000000047771, "tasks", 5, 3, "projects");
```

### Example 4: Fetch first three comments for a task

```deluge
response = zoho.projects.getRecords("zylker", 548000000047771, "comments", {"taskid": "548000000047888", "index": "1", "range": "3"}, 0, "projects");
```

## Response

Success:
```json
{
  "tasks": [
    {
      "id": 548000000047899,
      "name": "task 2",
      "priority": "None",
      "percent_complete": "100",
      "completed": true,
      "status": {
        "name": "Closed",
        "type": "closed"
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
