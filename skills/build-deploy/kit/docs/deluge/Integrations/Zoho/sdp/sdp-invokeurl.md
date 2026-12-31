# SDP Cloud Invoke URL

Makes HTTP calls to SDP Cloud API endpoints. No authentication headers are required. Only SDP Cloud API endpoints can be invoked. The domain name can be omitted in the URL.

## Syntax

```
<variable> = zoho.sdp.invokeUrl
[
  url: <url_value>
  type: <type_value>
  headers: <headers_value>
  content-type: <content_type_value>
  parameters: <parameters_value>
  detailed: <detailed_value>
  response-format: <response_format_value>
  response-decoding: <encoding_format_value>
];
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE / FILE / TEXT / LIST | Holds the response returned by SDP Cloud. |
| `<url_value>` | TEXT | SDP Cloud API endpoint URL. The domain name can be omitted (e.g., `/api/v3/requests`). |
| `<type_value>` | Constant | HTTP method. Allowed values: `GET`, `POST`, `PUT`, `PATCH`, `DELETE`. Default: `GET`. |
| `<headers_value>` | KEY-VALUE | HTTP headers to include in the request. |
| `<content_type_value>` | TEXT | Content type of the request body. Default: `application/x-www-form-urlencoded` for KEY-VALUE body, `text/plain` for TEXT body. |
| `<parameters_value>` | TEXT / FILE / KEY-VALUE | Request body content. |
| `<detailed_value>` | BOOLEAN | If `true`, returns HTTP status code, headers, and content as KEY-VALUE. Default: `false`. |
| `<response_format_value>` | Constant | If set to `FILE`, returns the response as a FILE object. |
| `<encoding_format_value>` | TEXT | Character encoding to decode the response. Default: `UTF-8`. |

## Example 1: Upload a file attachment

```deluge
pdf_file = invokeurl
[
  url: "http://www.africau.edu/images/default/sample.pdf"
  type: GET
];

response = zoho.sdp.invokeUrl
[
  url: "/api/v3/requests/317300000011534/_uploads"
  type: POST
  parameters: {"filename": pdf_file, "addtoattachment": "true"}
];
```

## Example 2: All parameters

Creates a worklog entry on a request, returning full HTTP response details decoded in UTF-8.

```deluge
response = zoho.sdp.invokeUrl
[
  url: "/api/v3/requests/317300000011534/worklogs"
  type: POST
  headers: {"Accept": "application/vnd.manageengine.sdp.v3+json"}
  content-type: "application/x-www-form-urlencoded"
  parameters: {"input_data": "{\"worklog\":{\"description\":\"Diagnosed the network issue\",\"technician\":{\"name\":\"Shawn\"}}}"}
  detailed: true
  response-format: FILE
  response-decoding: "UTF-8"
];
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
  "files": [
    {
      "request": {
        "id": "317300000011534"
      },
      "size": "3028",
      "content_type": "application/pdf",
      "module": "Request",
      "file_id": "5001",
      "name": "sample.pdf",
      "id": "317300000011601"
    }
  ]
}
```
