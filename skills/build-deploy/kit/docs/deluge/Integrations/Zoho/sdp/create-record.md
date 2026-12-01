# Create Record

Creates a new record in a specified SDP Cloud module. Currently, only the Request module is supported.

## Syntax

```
<variable> = zoho.sdp.create(<module>, <data_map>, <app_account_name>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by SDP Cloud. |
| `<module>` | TEXT | Name of the module. Currently, only `"Request"` is supported. |
| `<data_map>` | KEY-VALUE | Field values for the new record. Refer to the SDP Cloud API for field names. |
| `<app_account_name>` | TEXT | SDP Cloud account name. Pass an empty string to use the default account. Obtain the account name from the SDP Cloud URL: `https://sdpondemand.zoho.com/app/<account_name>/HomePage.do`. |
| `<connection>` | TEXT | SDP Cloud connection name. |

## data_map Keys (Request)

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `subject` | TEXT | Yes | Subject of the request. |
| `requester` | KEY-VALUE | No | Requester details. Use `{"name": "<name>"}`. |
| `category` | KEY-VALUE | No | Category of the request. Use `{"name": "<category_name>"}`. |
| `subcategory` | KEY-VALUE | No | Subcategory of the request. Use `{"name": "<subcategory_name>"}`. |

## Example

```deluge
response = zoho.sdp.create("Request", {"subject": "OS installation", "requester": {"name": "Shawn"}, "category": {"name": "Operating System"}, "subcategory": {"name": "Windows XP"}}, "", "sdp_connection");
```

## Response

Success:
```json
{
  "request": {
    "subject": "OS installation",
    "id": "317300000011534",
    "requester": {
      "name": "Shawn",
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
| Invalid or non-existent module | `4007` | Invalid URL accessed |
| Incorrect or non-existent field name | `4001` | EXTRA_KEY_FOUND_IN_JSON |
| Invalid value for a field | `4001` | — (field name returned in response) |
