# Get Portals

Retrieves details of all portals in Zoho Projects. Applicable to all Zoho services except Zoho Creator.

**Rate limit:** Executing this task more than 100 times within 2 minutes blocks further execution for 30 minutes.

**Required scope:** `ZohoProjects.portals.READ`

## Syntax

```
<variable> = zoho.projects.getPortals(<connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Projects. |
| `<connection>` | TEXT | Zoho Projects connection name. |

## Example

```deluge
response = zoho.projects.getPortals("projects");
```

## Response

Success:
```json
{
  "login_id": "58000070",
  "portals": [
    {
      "id": 58000095,
      "name": "zylker",
      "role": "admin",
      "plan": "Enterprise",
      "project_count": {
        "active": 1
      },
      "gmt_time_zone": "(GMT 5:30) India Standard Time"
    }
  ]
}
```
