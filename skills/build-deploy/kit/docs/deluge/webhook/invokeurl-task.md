# invokeUrl task for API calls

The **invokeUrl task** in Deluge is an HTTP client that lets you access and modify web resources via HTTP calls, access data from one Zoho service in another using API URLs, and access data from third-party services connected to your Zoho service via API URLs. It integrates with external APIs through [connections](../../connections/connections.md).

**Important notes:**

- The task throws a **"socket timeout error"** if the web resource or API takes more than **40 seconds** to respond. The task will terminate, and you should retry after some time.
- In Zoho Creator, the task can download files up to **5 MB** (some older accounts allow up to 50 MB, which will be reduced eventually).
- In other Zoho services, you can download Zoho domain files up to **15 MB** and other domain files up to **5 MB**.
- Each invokeUrl execution counts against your external API call limits as per your Creator plan.

## Syntax

```
response = invokeUrl
[
  url: <url_value>
  type: [<type_value>]
  headers: [<headers_value>]
  body: [<body_value>]
  parameters: [<parameters_value>]
  files: [<files_value>]
  connection: [<connection_name>]
  detailed: [<detailed_value>]
  response-format: [<response_format_value>]
  response-decoding: [<encoding_format_value>]
];
```

| Parameter           | Data type                          | Description                                                                                  |
|---------------------|----------------------------------|----------------------------------------------------------------------------------------------|
| `<response>`        | KEY-VALUE / FILE / TEXT / LIST   | Variable to store the response returned by the API call.                                    |
| `<url_value>`       | TEXT                             | The request URL to access resources. URLs with user-created SSL certificates cannot be invoked. |
| `<type_value>`      | Constant (optional)               | HTTP request method. Allowed: GET, POST, PUT, PATCH, DELETE, OPTIONS. Default: GET. OPTIONS checks allowed server actions without sending data. |
| `<headers_value>`   | KEY-VALUE (optional)              | HTTP headers to include in the request.                                                     |
| `<body_value>`      | TEXT / FILE / KEY-VALUE (optional) | Data sent in the request body. Content-Type header must match the body format. Cannot be used with `parameters`. Default content-types depend on data type: Raw (text/plain), Form data (multipart/form-data), Binary (application/octet-stream). |
| `<parameters_value>`| TEXT / FILE / KEY-VALUE (optional) | Request body when `body` is not used. For GET/DELETE, sent as query parameters. Supports raw text, x-www-form-urlencoded, multipart/form-data (if content-type is multipart/form-data), and binary (application/octet-stream). Binary not applicable in Zoho Creator. |
| `<files_value>`     | FILE / TEXT / KEY-VALUE / LIST (optional) | In Zoho Creator, used to send multipart form-data files. Can also be used in other services but recommended to use `body` with multipart/form-data content-type. Use `toFile` function to convert text to file (not applicable in Zoho Creator). Files must be ≤ 50MB in Zoho Creator. |
| `<connection_name>` | TEXT (required for authenticated calls) | Name of the connection to use for authentication. Always supply it when calling a Zoho or third-party service that needs auth — never omit it or hardcode tokens. Use a built-in connection if `fetchAllConnector` lists the service; for an unlisted Zoho service use `zoho_oauth`; otherwise a custom connection (see [connections/index](../../connections/index.md)). Multiple connections can exist for the same service. |
| `<detailed_value>`  | BOOLEAN (optional)               | If true, returns detailed response including HTTP status code, headers, and content. Default: false. |
| `<response_format_value>` | Constant (optional)          | How to handle the response: NONE (no response), STRING (convert response to string), FILE (convert response to file). STRING and FILE not applicable in Zoho Creator. |
| `<encoding_format_value>` | TEXT (optional)              | Character encoding to decode the response. Default: UTF-8. See [Supported encoding schemes](#supported-encoding-schemes) below. |

## Examples

### Example 1: Fetch a file from the web

Fetch an image from a URL:

```
response = invokeUrl
[
  url: "http://www.thenonlinearpath.com/wp-content/uploads/2016/05/GoodVibesOnly.png"
  type: GET
];
```

`response` contains the file object of the fetched image.

### Example 2: Upload file to Zoho WorkDrive

Download a file from the web and upload it to Zoho WorkDrive:

```
// Download file from web
fileToUpload = invokeUrl
[
  url: "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf"
  type: GET
];
info fileToUpload;

// Prepare request body with parent folder ID and file content
bodyParam = map();
bodyParam.put("parent_id", "0567s97d5252736c84d2981f138baeb237312");
bodyParam.put("content", fileToUpload);

// Upload file to WorkDrive
uploadResp = invokeUrl
[
  url: "https://workdrive.zoho.com/api/v1/upload"
  type: POST
  body: bodyParam
  connection: "workdrive_connection"
];
info uploadResp;
```

`workdrive_connection` is the authorized connection for WorkDrive.

### Example 3: Fetch the list of files from the connected Dropbox account

Fetch files from a Dropbox folder using Dropbox API:

```
// Set parameters for Dropbox API
raw_data = Map();
raw_data.put("path", "/test_folder");

// Set headers for Dropbox API
header_data = Map();
header_data.put("Content-Type", "application/json");

// Invoke Dropbox API to list files
response = invokeUrl
[
  url: "https://api.dropboxapi.com/2/files/list_folder"
  type: POST
  parameters: raw_data.toString()
  headers: header_data
  connection: "dropbox_connection"
];
```

The folder path is passed as a JSON string in `parameters`; `dropbox_connection` is the authorized Dropbox connection.

### Example 4: Upload a list of files to the Candidates module of Zoho Recruit

Attach two files to a candidate record in Zoho Recruit:

```
// Download files from web
cv = invokeUrl [ url: "https://www.office.xerox.com/latest/SFTBR-04U.PDF" ];
cover_letter = invokeUrl [ url: "https://filesamples.com/samples/document/txt/sample1.txt" ];

// Create parameter key-value pairs
param1 = {"stringPart":"true", "paramName":"id", "content":"690423000000432208"};
param2 = {"stringPart":"true", "paramName":"type", "content":"Resume"};
param3 = {"stringPart":"true", "paramName":"version", "content":"2"};

// Add files and parameters to a list
file_list = List();
file_list.add(cv);
file_list.add(cover_letter);
file_list.add(param1);
file_list.add(param2);
file_list.add(param3);

// Upload files to Zoho Recruit Candidate module
response = invokeUrl
[
  url: "https://recruit.zoho.com/recruit/private/json/Candidates/uploadFile"
  type: POST
  files: file_list
  connection: "recruit_oauth_connection"
];
info response;
```

Files and parameters are sent as multipart form-data via `files`; `recruit_oauth_connection` is the authorized connection for Zoho Recruit.

### Example 5: Remove a whitelisted email in Zoho Mail using invokeUrl

Remove a whitelisted email address from spam settings:

```
// Define parameters for whitelist removal
param = {
  "spamCategory": "whiteListEmail",
  "whiteListEmail": {"mysupply@mysupplydomain.com"}
};

response = invokeUrl
[
  url: "https://mail.zoho.com/api/organization/68XXXXX72/antispam/data"
  type: DELETE
  body: param.toString()
  headers: {"content-type": "application/json"}
  connection: "mail_connection"
];
info response;
```

`mail_connection` is the authorized connection for Zoho Mail.

### Example 6: Create a contact in Zoho Books

Add a new contact to Zoho Books:

```
// Prepare contact information
contact_info = Map();
contact_info.put("contact_name", "Shawn");

// Create contact via API
response = invokeUrl
[
  url: "https://books.zoho.com/api/v3/contacts?organization_id=53792286"
  type: POST
  body: contact_info.toString()
  headers: {"content-type": "application/json"}
  connection: "books_connection"
];
info response;
```

`books_connection` is the authorized connection for Zoho Books.

### Example 7: Upload file to Dropbox

Upload a PDF file to Dropbox:

```
// Download file from web
fileToUpload = invokeUrl
[
  url: "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf"
  type: GET
];

// Prepare Dropbox API arguments in headers
hd = {"path": "/dummy.pdf", "mode": "add", "autorename": true, "mute": false, "strict_conflict": false};
driveheaders = Map();
driveheaders.put("Dropbox-Api-Arg", hd.toString());

// Upload file to Dropbox
uploadResp = invokeUrl
[
  url: "https://content.dropboxapi.com/2/files/upload"
  type: POST
  body: fileToUpload
  headers: driveheaders
  connection: "dropbox_connection"
];
info uploadResp;
```

File metadata is passed in the `Dropbox-Api-Arg` header.

### Example 8: Upload an attachment to a Zoho CRM record

Fetch a file from the web and upload it as an attachment on a CRM Leads record using the multipart `body` pattern:

```
// Fetch file from web
Attachment = invokeUrl
[
  url: "https://www.cmu.edu/blackboard/files/evaluate/tests-example.xls"
  type: GET
];

// Record ID to upload attachment
Record_ID = "2689962xxxxx509150";

// Upload attachment to CRM Lead
response = invokeUrl
[
  url: "https://www.zohoapis.com/crm/v7/Leads/" + Record_ID + "/Attachments"
  type: POST
  body: {{"param-name": "file", "param-value": Attachment}}
  connection: "zohocrm_connection"
];
info response;
```

The `body` uses the multipart FILE format `{{"param-name": <key>, "param-value": <File>}}`; `zohocrm_connection` is the authorized connection for Zoho CRM.

## Response Format

When the `detailed` parameter is set to `true`, the response includes the HTTP status code, headers, and content in the following format:

```json
{
  "responseText": "GoodVibesOnly.png",
  "responseHeader": {
    "date": "Wed, 23 Oct 2019 10:03:31 GMT",
    "server": "Apache",
    "content-length": "159500",
    "expires": "Wed, 23 Oct 2019 16:03:31 GMT",
    "x-endurance-cache-level": "2",
    "x-cache-lookup": "MISS from 172.30.232.40:3128",
    "via": "1.1 172.30.232.40 (squid/4.1)",
    "last-modified": "Wed, 04 May 2016 01:44:18 GMT",
    "content-type": "image/png",
    "connection": "keep-alive",
    "x-cache": "MISS from 172.30.232.40",
    "accept-ranges": "bytes",
    "cache-control": "max-age=21600"
  },
  "responseCode": 200
}
```

To extract the content-type from the response header:

```
contentType = response.get("responseHeader").get("content-type");
```

## Notes

### Supported encoding schemes

The invokeUrl task supports the following character encodings (used with `response-decoding`):

Big5, Big5-HKSCS, CESU-8, EUC-JP, EUC-KR, GB18030, GB2312, GBK, IBM-Thai, IBM00858, IBM01140, IBM01141, IBM01142, IBM01143, IBM01144, IBM01145, IBM01146, IBM01147, IBM01148, IBM01149, IBM037, IBM1026, IBM1047, IBM273, IBM277, IBM278, IBM280, IBM284, IBM285, IBM290, IBM297, IBM420, IBM424, IBM437, IBM500, IBM775, IBM850, IBM852, IBM855, IBM857, IBM860, IBM861, IBM862, IBM863, IBM864, IBM865, IBM866, IBM868, IBM869, IBM870, IBM871, IBM918, ISO-2022-CN, ISO-2022-JP, ISO-2022-JP-2, ISO-2022-KR, ISO-8859-1, ISO-8859-2, ISO-8859-3, ISO-8859-4, ISO-8859-5, ISO-8859-6, ISO-8859-7, ISO-8859-8, ISO-8859-9, ISO-8859-13, ISO-8859-15, JIS_X0201, JIS_X0212-1990, KOI8-R, KOI8-U, Shift_JIS, TIS-620, US-ASCII, UTF-8, UTF-16, UTF-16BE, UTF-16LE, UTF-32, UTF-32BE, UTF-32LE, windows-1250, windows-1251, windows-1252, windows-1253, windows-1254, windows-1255, windows-1256, windows-1257, windows-1258, windows-31j, x-Big5-HKSCS-2001, x-Big5-Solaris, x-COMPOUND_TEXT, x-euc-jp-linux, x-EUC-TW, x-eucJP-Open, x-IBM1006, x-IBM1025, x-IBM1046, x-IBM1097, x-IBM1098, x-IBM1112, x-IBM1122, x-IBM1123, x-IBM1124, x-IBM1166, x-IBM1364, x-IBM1381, x-IBM1383, x-IBM300, x-IBM33722, x-IBM737, x-IBM833, x-IBM834, x-IBM856, x-IBM874, x-IBM875, x-IBM921, x-IBM922, x-IBM930, x-IBM933, x-IBM935, x-IBM937, x-IBM939, x-IBM942, x-IBM942C, x-IBM943, x-IBM943C, x-IBM948, x-IBM949, x-IBM949C, x-IBM950, x-IBM964, x-IBM970, x-ISCII91, x-ISO-2022-CN-CNS, x-ISO-2022-CN-GB, x-iso-8859-11, x-JIS0208, x-JISAutoDetect, x-Johab, x-MacArabic, x-MacCentralEurope, x-MacCroatian, x-MacCyrillic, x-MacDingbat, x-MacGreek, x-MacHebrew, x-MacIceland, x-MacRoman, x-MacRomania, x-MacSymbol, x-MacThai, x-MacTurkish, x-MacUkraine, x-MS932_0213, x-MS950-HKSCS, x-MS950-HKSCS-XP, x-mswin-936, x-PCK, x-SJIS_0213, x-UTF-16LE-BOM, X-UTF-32BE-BOM, X-UTF-32LE-BOM, x-windows-50220, x-windows-50221, x-windows-874, x-windows-949, x-windows-950, x-windows-iso2022jp.

### Allowed ports

**From services other than Zoho Creator:**

| Setup  | Allowed ports                                                                                                          |
|--------|------------------------------------------------------------------------------------------------------------------------|
| US, CN | 82, 2719, 3000, 3003, 4433, 8000, 8001, 8011, 8080, 8081, 8082, 8085, 8088, 8090, 8243, 8443, 8800, 9001, 9090, 30618, 54895 |
| EU, IN | 8011, 8082, 9001                                                                                                       |

**From Zoho Creator:** all ports in the range **80 to 65535** are allowed in all setups.

## Related Links

- [Connections](../../connections/connections.md)
- [invokeAPI task](invokeapitask.md)
- [invokeAction task](invokeaction-task.md) — strongly-typed calls to connector-defined actions
