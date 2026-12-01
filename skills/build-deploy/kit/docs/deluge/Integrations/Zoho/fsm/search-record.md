# Search Records

Searches for records in a Zoho FSM module by a specified field value. Not applicable to Zoho Creator.

## Syntax

```
<variable> = zoho.fsm.searchRecordsByField(<module_name>, <field_name>, <search_string>, <optional_data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho FSM. |
| `<module_name>` | TEXT | API name of the module to search. Refer to the Zoho FSM API for supported modules and searchable fields. |
| `<field_name>` | TEXT | API name of the field to search by. |
| `<search_string>` | TEXT | Value to search for in the specified field. |
| `<optional_data_map>` | KEY-VALUE | Additional parameters. Pass `Map()` if not used. See keys below. |
| `<connection>` | TEXT | Zoho FSM connection name. |

## optional_data_map Keys

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `page` | NUMBER | No | Page number to fetch. Default is 1. |
| `per_page` | NUMBER | No | Number of records per page. Default is 200. |

## Example

```deluge
response = zoho.fsm.searchRecordsByField("Contacts", "Last_Name", "Robins", {"page": 1, "per_page": 1}, "fsm_connection");
```

## Response

Success:
```json
{
  "data": [
    {
      "id": "143900000050511",
      "First_Name": "Lucy",
      "Last_Name": "Robins",
      "Full_Name": "Ms. Lucy Robins",
      "Email": "l.robins@zylker.com",
      "Phone": "111-111-1111",
      "Currency": "USD",
      "Created_Time": "2023-04-19T14:43:37+05:30",
      "Modified_Time": "2023-04-19T14:43:37+05:30"
    }
  ],
  "info": {
    "page": 1,
    "per_page": 1,
    "count": 1,
    "more_records": true
  }
}
```

Failure:

| Cause | Code | Message |
|-------|------|---------|
| Invalid module name | `INVALID_MODULE` | The module name is invalid. |
| Invalid field name | `INVALID_DATA` | The field name provided is invalid. |
