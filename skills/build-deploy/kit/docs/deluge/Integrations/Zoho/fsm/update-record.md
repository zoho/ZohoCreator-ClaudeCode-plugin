# Update Record

Updates a record in a specified Zoho FSM module. Supported modules: Assets, Companies, Contacts, Estimates, Requests, Scheduled_Maintenances, Service_And_Parts, Service_Appointments, Time_Off, Work_Orders. Applicable to all Zoho services except Zoho Creator.

## Syntax

```
<variable> = zoho.fsm.updateRecord(<module_name>, <record_ID>, <record_details>, <optional_data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho FSM. |
| `<module_name>` | TEXT | API name of the module where the record will be updated. |
| `<record_ID>` | NUMBER | Unique ID of the record to update. |
| `<record_details>` | KEY-VALUE | Updated field values. Keys vary by module — refer to the Zoho FSM API for field names. |
| `<optional_data_map>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho FSM connection name. |

## Example

```deluge
response = zoho.fsm.updateRecord("Requests", 143900000018513, {"Priority": "High"}, Map(), "fsm_connection");
```

## Response

Success:
```json
{
  "data": [
    {
      "code": "SUCCESS",
      "status": "success",
      "message": "record updated",
      "details": {
        "id": "143900000018513",
        "Modified_Time": "2022-05-16T00:48:58-07:00",
        "Created_Time": "2022-05-12T03:42:38-07:00"
      }
    }
  ]
}
```

Failure:

| Cause | Code | Message |
|-------|------|---------|
| Invalid or non-existent record ID | `INVALID_DATA` | The record ID is invalid. |
| Invalid module name | `INVALID_MODULE` | The module name is invalid. |
| Invalid field value | `INVALID_DATA` | The field value provided is invalid. |
