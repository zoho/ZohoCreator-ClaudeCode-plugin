# Create Document

Uploads one or more documents to Zoho Sign to create a sign request in draft status. Each file must not exceed 50 MB.

## Syntax

```
<response> = zoho.sign.createDocument(<files>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Sign with document and request details. |
| `<files>` | FILE / LIST | The file or list of files to upload. |
| `<data_map>` | KEY-VALUE | Additional request details. Pass `Map()` if not used. |
| `<connection>` | TEXT | Zoho Sign connection name. |

## Example 1: Upload a single file

```deluge
pdf_file = invokeurl[url: "https://example.com/sample.pdf" type: GET];

response = zoho.sign.createDocument(pdf_file, {}, "sign_oauth_connection");
```

## Example 2: Upload multiple files with a request name

```deluge
file1 = invokeurl[url: "https://example.com/sample1.pdf" type: GET];
file2 = invokeurl[url: "https://example.com/sample2.pdf" type: GET];

response = zoho.sign.createDocument([file1, file2], {"data": {"requests": {"request_name": "NDA Agreement"}}}, "sign_oauth_connection");
```

## Response

Success:
```json
{
  "code": 0,
  "requests": {
    "request_status": "draft",
    "request_name": "NDA Agreement",
    "request_id": "2131000000010007",
    "document_ids": [
      {
        "document_name": "sample.pdf",
        "document_order": "0",
        "total_pages": 1,
        "document_id": "2131000000010001"
      }
    ],
    "owner_email": "john@zylker.com",
    "owner_id": "2131000000002003"
  },
  "message": "Document has been added",
  "status": "success"
}
```
