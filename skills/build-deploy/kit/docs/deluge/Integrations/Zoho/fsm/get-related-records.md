# Get Related Records

Retrieves related records (such as Work Orders, Notes, Tasks, or Contacts) for a record in a Zoho FSM module. Applicable to all Zoho services except Zoho Creator.

## Syntax

```
<variable> = zoho.fsm.getRelatedRecords(<relation_name>, <parent_module_name>, <record_id>, <page>, <per_page>, <optional_data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho FSM. |
| `<relation_name>` | TEXT | API name of the related list to fetch. Refer to the Zoho FSM API for supported relation names. |
| `<parent_module_name>` | TEXT | API name of the parent module. Refer to the Zoho FSM API for supported parent modules. |
| `<record_id>` | NUMBER | Unique ID of the parent record. |
| `<page>` | NUMBER | Page number to fetch. Default is 1. |
| `<per_page>` | NUMBER | Number of records per page. Default is 200. |
| `<optional_data_map>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho FSM connection name. |

## Example

```deluge
response = zoho.fsm.getRelatedRecords("Work_Orders", "Requests", 143900000018513, 1, 200, Map(), "fsm_connection");
```

## Response

Success:
```json
{
  "data": [
    {
      "id": "143900000018518",
      "Name": "WO9",
      "Status": "New",
      "Priority": "Medium",
      "Summary": "Bathroom floor repair",
      "Currency": "USD",
      "Grand_Total": 107,
      "Request": {
        "name": "REQ1",
        "id": "143900000018513"
      },
      "Contact": {
        "name": "Lucy Robins",
        "id": "143900000016122"
      },
      "Created_Time": "2022-05-13T00:51:11-07:00",
      "Modified_Time": "2022-05-16T00:48:59-07:00"
    }
  ],
  "info": {
    "page": 1,
    "per_page": 200,
    "count": 1,
    "more_records": false
  }
}
```

Failure:

| Cause | Code | Message |
|-------|------|---------|
| Invalid or non-existent record ID | `INVALID_DATA` | The record ID is invalid. |
| Invalid module or relation name | `INVALID_MODULE` | The module name is invalid. |
