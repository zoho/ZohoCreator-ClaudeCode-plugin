# Update Record

Updates a record in a specified SDP Cloud module. Currently, only the Request module is supported.

## Syntax

```
<variable> = zoho.sdp.update(<module>, <record_id>, <data_map>, <app_account_name>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by SDP Cloud. |
| `<module>` | TEXT | Name of the module. Currently, only `"Request"` is supported. |
| `<record_id>` | TEXT | ID of the record to update. |
| `<data_map>` | KEY-VALUE | Updated field values. Refer to the SDP Cloud API for field names. |
| `<app_account_name>` | TEXT | SDP Cloud account name. Pass an empty string to use the default account. Obtain the account name from the SDP Cloud URL: `https://sdpondemand.zoho.com/app/<account_name>/HomePage.do`. |
| `<connection>` | TEXT | SDP Cloud connection name. |

## data_map Keys (Request)

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `subcategory` | KEY-VALUE | No | Updated subcategory. Use `{"name": "<subcategory_name>"}`. |

## Example

```deluge
response = zoho.sdp.update("Request", "317300000011534", {"subcategory": {"name": "Mac OS X"}}, "", "sdp_connection");
```

## Response

Success:
```json
{
  "request": {
    "subject": "OS installation",
    "id": "317300000011534",
    "subcategory": {
      "name": "Mac OS X",
      "id": "317300000011755"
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
| Invalid or non-existent record ID | `4007` | Invalid URL accessed |
| Incorrect or non-existent field name | `4001` | EXTRA_KEY_FOUND_IN_JSON |
| Invalid value for a field | `4001` | — (field name returned in response) |
