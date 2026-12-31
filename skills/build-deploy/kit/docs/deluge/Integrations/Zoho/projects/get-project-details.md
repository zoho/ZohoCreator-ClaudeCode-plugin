# Get Project Details

Retrieves all projects from a specified portal in Zoho Projects. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.projects.READ`

## Syntax

```
<variable> = zoho.projects.getProjectDetails(<portal>, <status>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<portal>` | TEXT / NUMBER | Name or ID of the portal. |
| `<status>` | TEXT | Status filter for projects. Allowed values: `active`, `archived`, `template`. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## Example

```deluge
response = zoho.projects.getProjectDetails("zylker", "active", "projects");
```

## Response

Success:
```json
[
  {
    "name": "ERP",
    "id": 548000000047771,
    "status": "active"
  },
  {
    "name": "Explore Zoho Projects!",
    "id": 548000000047671,
    "status": "active"
  }
]
```
