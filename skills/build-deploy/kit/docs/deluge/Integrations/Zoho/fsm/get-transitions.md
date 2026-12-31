# Get Transitions

Retrieves all possible status transitions for a record in a specified Zoho FSM module. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.fsm.getTransitions(<module_name>, <record_id>, <optional_data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho FSM. |
| `<module_name>` | TEXT | API name of the module whose record's transitions to fetch. |
| `<record_id>` | TEXT | Unique ID of the record. |
| `<optional_data_map>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho FSM connection name. |

## Example

```deluge
response = zoho.fsm.getTransitions("Service_Appointments", "143900000018571", Map(), "fsm_connection");
```

## Response

Success:
```json
{
  "code": "SUCCESS",
  "status": "success",
  "process_info": {
    "api_name": "Status",
    "field_label": "Status",
    "field_value": "New",
    "name": "Service Appointments"
  },
  "transitions": [
    {
      "id": "237300000016905",
      "name": "Schedule",
      "next_field_value": "Scheduled",
      "type": "primary",
      "enabled": true
    },
    {
      "id": "237300000016906",
      "name": "Cancel",
      "next_field_value": "Cancelled",
      "enabled": true,
      "fields": [
        {
          "display_label": "Notes",
          "data_type": "notes",
          "mandatory": true
        }
      ]
    }
  ]
}
```

Failure:

| Cause | Code | Message |
|-------|------|---------|
| Invalid or non-existent record ID | `INVALID_DATA` | The record ID is invalid. |
| Invalid module name | `INVALID_MODULE` | The module name is invalid. |
