# Associate Record

Creates a new record in a specified submodule (Notes or Worklogs) and associates it with a parent record in the SDP Cloud Request module.

## Syntax

```
<variable> = zoho.sdp.associate(<sub_module>, <record_id>, <data_map>, <app_account_name>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by SDP Cloud. |
| `<sub_module>` | TEXT | Name of the submodule in which the record will be created. Supported values: `"Notes"`, `"Worklogs"`. |
| `<record_id>` | NUMBER | ID of the Request record to associate the new record with. |
| `<data_map>` | KEY-VALUE | Field values for the new record. Keys vary by submodule — refer to the SDP Cloud API for Notes and Worklogs field names. |
| `<app_account_name>` | TEXT | SDP Cloud account name. Pass an empty string to use the default account. Obtain the account name from the SDP Cloud URL: `https://sdpondemand.zoho.com/app/<account_name>/HomePage.do`. |
| `<connection>` | TEXT | SDP Cloud connection name. |

## data_map Keys (Notes)

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `description` | TEXT | Yes | Content of the note. |

## Example

```deluge
response = zoho.sdp.associate("Notes", 317300000011534, {"description": "A new request has been initiated"}, "", "sdp_connection");
```

## Response

Success:
```json
{
  "response_status": {
    "status_code": 2000,
    "status": "success"
  },
  "request_note": {
    "created_time": {
      "display_value": "Sep 25, 2019 05:51 PM",
      "value": "1569414114264"
    },
    "request": {
      "display_id": "1",
      "subject": "OS installation",
      "id": "317300000011534"
    },
    "show_to_requester": false,
    "description": "A new request has been initiated",
    "id": "317300000011023"
  }
}
```

Failure:

| Cause | Status Code | Message |
|-------|-------------|---------|
| Invalid or non-existent record ID | `4007` | Invalid URL accessed |
| Incorrect or non-existent field name | `4001` | EXTRA_KEY_FOUND_IN_JSON |
| Empty value for required field | `4012` | — |
