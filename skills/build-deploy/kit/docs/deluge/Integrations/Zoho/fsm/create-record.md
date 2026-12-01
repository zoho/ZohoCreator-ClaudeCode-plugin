# Create Record

Creates a record in a specified Zoho FSM module. Supported modules: Assets, Companies, Contacts, Estimates, Invoices, Requests, Scheduled_Maintenances, Service_And_Parts, Service_Appointments, Time_Off, Work_Orders. Applicable to all Zoho services except Zoho Creator.

## Syntax

```
<variable> = zoho.fsm.createRecord(<module_name>, <record_details>, <optional_data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho FSM. |
| `<module_name>` | TEXT | API name of the module where the record will be created. |
| `<record_details>` | KEY-VALUE | Field values for the record. Keys vary by module — refer to the Zoho FSM API for module-specific mandatory fields. |
| `<optional_data_map>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho FSM connection name. |

## Example

```deluge
response = zoho.fsm.createRecord("Requests", {"Summary": "Bathroom floor repair", "Status": "New", "Contact": "143900000016122", "Territory": "143900000016118", "Service_Address": {"id": "143900000016123"}, "Billing_Address": {"id": "143900000016123"}}, Map(), "fsm_connection");
```

## Response

Success:
```json
{
  "result": "success",
  "code": "SUCCESS",
  "status": "success",
  "data": {
    "Requests": [
      {
        "id": "143900000018571",
        "UID": "Requests_0",
        "TabName": "Requests",
        "Created_Time": "2022-05-16T03:56:17-07:00",
        "Modified_Time": "2022-05-16T03:56:17-07:00"
      }
    ]
  }
}
```

Failure:

| Cause | Code | Message |
|-------|------|---------|
| Missing mandatory field | `MANDATORY_NOT_FOUND` | Required field not found. |
| Invalid module name | `INVALID_MODULE` | The module name is invalid. |
| Invalid field value | `INVALID_DATA` | The field value provided is invalid. |
