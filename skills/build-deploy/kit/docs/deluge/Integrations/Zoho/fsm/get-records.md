# Get Records

Retrieves records from a specified Zoho FSM module with support for pagination and sorting. Supported modules: Assets, Companies, Contacts, Estimates, Invoices, Requests, Scheduled_Maintenances, Service_And_Parts, Service_Appointments, Territories, Time_Off, Work_Orders, Work_Types. Applicable to all Zoho services except Zoho Creator.

## Syntax

```
<variable> = zoho.fsm.getRecords(<module_name>, <page>, <per_page>, <optional_data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho FSM. |
| `<module_name>` | TEXT | API name of the module to fetch records from. |
| `<page>` | NUMBER | Page number to fetch. Default is 1. |
| `<per_page>` | NUMBER | Number of records per page. Default is 200. |
| `<optional_data_map>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. See keys below. |
| `<connection>` | TEXT | Zoho FSM connection name. |

## optional_data_map Keys

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `sort_by` | TEXT | No | Field API name to sort by. |
| `sort_order` | TEXT | No | Sort direction. Allowed values: `"asc"`, `"desc"`. |

## Example

```deluge
response = zoho.fsm.getRecords("Requests", 1, 4, {"sort_by": "Name", "sort_order": "desc"}, "fsm_connection");
```

## Response

Success:
```json
{
  "data": [
    {
      "id": "143900000018571",
      "Name": "REQ13",
      "Status": "New",
      "Priority": null,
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
      "Created_Time": "2022-05-16T03:56:17-07:00",
      "Modified_Time": "2022-05-16T03:56:17-07:00"
    }
  ],
  "info": {
    "page": 1,
    "per_page": 4,
    "count": 3,
    "more_records": false
  }
}
```

Failure:

| Cause | Code | Message |
|-------|------|---------|
| Invalid module name | `INVALID_MODULE` | The module name is invalid. |
| Invalid sort field | `INVALID_DATA` | The field provided for sorting is invalid. |
