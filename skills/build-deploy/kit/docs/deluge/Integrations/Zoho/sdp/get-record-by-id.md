# Get Record by ID

Retrieves a specific record by its ID from a specified SDP Cloud module. Currently, only the Request module is supported.

## Syntax

```
<variable> = zoho.sdp.getRecordById(<module>, <record_id>, <app_account_name>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by SDP Cloud. |
| `<module>` | TEXT | Name of the module. Currently, only `"Request"` is supported. |
| `<record_id>` | NUMBER | ID of the record to fetch. |
| `<app_account_name>` | TEXT | SDP Cloud account name. Pass an empty string to use the default account. Obtain the account name from the SDP Cloud URL: `https://sdpondemand.zoho.com/app/<account_name>/HomePage.do`. |
| `<connection>` | TEXT | SDP Cloud connection name. |

## Example

```deluge
response = zoho.sdp.getRecordById("Request", 317300000011534, "", "sdp_connection");
```

## Response

Success:
```json
{
  "request": {
    "subject": "OS installation",
    "id": "317300000011534",
    "requester": {
      "name": "Tom",
      "id": "317300000011338"
    },
    "subcategory": {
      "name": "Windows XP",
      "id": "317300000006747"
    },
    "category": {
      "name": "Operating System",
      "id": "317300000006705"
    },
    "status": {
      "name": "Open",
      "id": "317300000006657"
    },
    "created_time": {
      "display_value": "Sep 20, 2019 05:01 PM",
      "value": "1568979088854"
    }
  },
  "response_status": {
    "status_code": 2000,
    "status": "success"
  }
}
```

Failure:

| Cause | Status Code | Message |
|-------|-------------|---------|
| Invalid or non-existent record ID | `4007` | Invalid URL accessed |
