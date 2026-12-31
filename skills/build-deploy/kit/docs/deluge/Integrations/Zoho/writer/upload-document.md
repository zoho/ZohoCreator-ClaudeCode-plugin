# Upload Document

Uploads a document to Zoho Writer. In Zoho Creator, files from file upload fields can also be used.

## Syntax

```
<variable> = zoho.writer.uploadDocument(<content>, <file_name>, <folder_id>, <password>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Writer with the uploaded document's metadata. |
| `<content>` | FILE | Document to upload. Supported formats: `.doc`, `.docx`, `.rtf`, `.odt`, `.html`, `.txt`, `.htm`, `.zdoc`, `.zip`. |
| `<file_name>` | TEXT | Name for the uploaded document. |
| `<folder_id>` | TEXT | ID of the Zoho Docs folder. Obtain from the folder URL: `https://docs.zoho.com/home#folder/<folder_id>`. |
| `<password>` | TEXT | Password for password-protected files. Pass an empty string if not protected. |
| `<connection>` | TEXT | Zoho Writer connection name. |

## Example

```deluge
file_content = invokeurl
[
    url: "http://homepages.inf.ed.ac.uk/neilb/TestWordDoc.doc"
    type: GET
];
response = zoho.writer.uploadDocument(file_content, "Q2 Report", "rrxzk387b5db17dd343f5335cd440", "", "writer_oauth_connection");
```

## Response

Success:
```json
{
  "document_id": "cvqh0XXXXXXXXXXXXXXXXXXXXXXXXXXXb35f5",
  "document_name": "Q2 Report",
  "role": "OWNER",
  "type": "document",
  "open_url": "https://writer.zoho.com/writer/open/cvqh0XXXXXXXXXXXXXXXXXXXXXXXXXXXb35f5",
  "download_url": "https://writer.zoho.com/api/v1/download/cvqh0XXXXXXXXXXXXXXXXXXXXXXXXXXXb35f5",
  "created_time": "2024-05-01T05:14:43Z",
  "status": "active"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Unsupported file type | `R1008` | The file you're trying to import seems to be in an unsupported content-type. |
