# Create Project

Creates a new project in a specified Zoho Projects portal. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.projects.CREATE`

## Syntax

```
<variable> = zoho.projects.createProject(<portal>, <values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<portal>` | TEXT | Name of the portal in which to create the project. |
| `<values>` | KEY-VALUE | Project field values. See keys below. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## values Keys

| Key | Type | Mandatory | Description |
|-----|------|----------|-------------|
| `name` | TEXT | Yes | Project name (max 100 characters). |
| `description` | TEXT | No | Project description. |
| `start_date` | TEXT (MM-DD-YYYY) | No | Project start date. |
| `end_date` | TEXT (MM-DD-YYYY) | No | Project end date. |
| `owner` | NUMBER | No | Zoho user ID of the project owner. Defaults to the creator. |
| `template_id` | NUMBER | No | Template reference ID. |
| `public` | TEXT | No | Allowed values: `yes`, `no`. |

## Example

```deluge
response = zoho.projects.createProject("zylker", {"name": "Sales"}, "projects");
```

## Response

Success:
```json
{
  "projects": [
    {
      "id": 548000000047005,
      "name": "Sales",
      "status": "active",
      "owner_name": "Shawn",
      "created_date": "08-13-2019",
      "billing_status": "Billable"
    }
  ]
}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Invalid portal name | 6504 | `{"error": {"code": 6504, "message": "Domain Not Available"}}` |
| Missing mandatory field | 6831 | `{"error": {"code": 6831, "message": "Input Parameter Missing"}}` |
