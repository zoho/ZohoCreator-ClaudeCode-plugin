# Get Record By ID

Retrieves details of a specific record from a Zoho FSM module using its ID. Supported modules: Assets, Companies, Contacts, Estimates, Requests, Scheduled_Maintenances, Service_And_Parts, Service_Appointments, Territories, Time_Off, Work_Orders, Work_Types. Applicable to all Zoho services except Zoho Creator.

## Syntax

```
<variable> = zoho.fsm.getRecordById(<module_name>, <record_ID>, <optional_data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho FSM. |
| `<module_name>` | TEXT | API name of the module to fetch the record from. |
| `<record_ID>` | NUMBER | Unique ID of the record to retrieve. |
| `<optional_data_map>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho FSM connection name. |

## Example

```deluge
response = zoho.fsm.getRecordById("Requests", 143900000018571, Map(), "fsm_connection");
```

## Response

Success:
```json
{
  "data": [
    {
      "id": "143900000018571",
      "Name": "REQ1",
      "Status": "Work In Progress",
      "Priority": "Medium",
      "Summary": "Bathroom floor repair",
      "Currency": "USD",
      "Contact": {
        "name": "Lucy Robins",
        "id": "143900000016122"
      },
      "Territory": {
        "name": "Colona",
        "id": "143900000016118"
      },
      "Created_Time": "2022-05-12T03:42:38-07:00",
      "Modified_Time": "2022-05-16T00:48:58-07:00"
    }
  ]
}
```

Failure:

| Cause | Code | Message |
|-------|------|---------|
| Invalid or non-existent record ID | `INVALID_DATA` | The record ID is invalid. |
| Invalid module name | `INVALID_MODULE` | The module name is invalid. |
