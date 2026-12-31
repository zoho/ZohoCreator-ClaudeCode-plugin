# Get Records

Retrieves records from a specified SDP Cloud module. Supports search criteria for filtering results. Currently, only the Request module is supported.

## Syntax

```
<variable> = zoho.sdp.getRecords(<module>, <index>, <range>, <search_value>, <app_account_name>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by SDP Cloud. |
| `<module>` | TEXT | Name of the module. Currently, only `"Request"` is supported. |
| `<index>` | NUMBER | Starting index for pagination. Starts from `1`. |
| `<range>` | NUMBER | Number of records to fetch. Maximum is `100`. |
| `<search_value>` | KEY-VALUE | Search criteria. Pass `Map()` to fetch all records. See keys below. |
| `<app_account_name>` | TEXT | SDP Cloud account name. Pass an empty string to use the default account. Obtain the account name from the SDP Cloud URL: `https://sdpondemand.zoho.com/app/<account_name>/HomePage.do`. |
| `<connection>` | TEXT | SDP Cloud connection name. |

## search_value Keys

| Key | Type | Mandatory | Description |
|-----|------|-----------|-------------|
| `search_criteria` | KEY-VALUE | No | Filter criteria. Must contain `field` (field API name), `condition` (e.g. `"is"`), and `value` (search value). |

## Example

```deluge
response = zoho.sdp.getRecords("Request", 1, 4, {"search_criteria": {"field": "subject", "condition": "is", "value": "OS installation"}}, "", "sdp_connection");
```

## Response

Success:
```json
{
  "response_status": [
    {
      "status_code": 2000,
      "status": "success"
    }
  ],
  "list_info": {
    "has_more_rows": false,
    "start_index": 1,
    "row_count": 1
  },
  "requests": [
    {
      "id": "317300000011534",
      "subject": "OS installation",
      "status": {
        "name": "Open",
        "id": "317300000006657"
      },
      "requester": {
        "name": "Tom",
        "id": "317300000011338"
      }
    }
  ]
}
```
