# Update Transitions

Updates the status of a record in a specified Zoho FSM transactional module by executing a transition. Use the **get-transitions** task to retrieve available transition IDs for the record. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.fsm.updateTransitions(<module_name>, <record_id>, <transition_details>, <optional_data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho FSM. |
| `<module_name>` | TEXT | API name of the module whose record's status will be updated. |
| `<record_id>` | TEXT | Unique ID of the record to transition. |
| `<transition_details>` | KEY-VALUE | Details for the transition. See keys below. |
| `<optional_data_map>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho FSM connection name. |

## transition_details Keys

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `blueprint` | LIST | Yes | List of transition objects. Each object must contain `transition_id` (ID of the target transition from the **get-transitions** task) and optionally `data` (a map of additional field values required by the transition, e.g. `Notes`). |

## Example

```deluge
response = zoho.fsm.updateTransitions("Service_Appointments", "143900000018571", {"blueprint": [{"transition_id": "237300000016906", "data": {"Notes": "Customer not present at the location"}}]}, Map(), "fsm_connection");
```

## Response

Success:
```json
{
  "code": "SUCCESS",
  "status": "success",
  "message": "Action executed successfully",
  "details": {},
  "actions": {
    "before": {},
    "after": {}
  }
}
```

Failure:

| Cause | Code | Message |
|-------|------|---------|
| Invalid or non-existent record ID | `INVALID_DATA` | The record ID is invalid. |
| Invalid transition ID | `INVALID_DATA` | The transition ID is invalid. |
| Missing required transition field | `MANDATORY_NOT_FOUND` | Required field not found. |
