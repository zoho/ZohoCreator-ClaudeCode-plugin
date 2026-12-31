# Attach File

Attaches a file to a specified record in Zoho CRM.

**Required scope:** `ZohoCRM.modules.ALL` and `ZohoCRM.modules.attachments.CREATE`

## Syntax

```
<variable> = zoho.crm.attachFile(<module>, <record_id>, <file_object>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, containing the attachment record's creation and modification details. |
| `<module>` | TEXT | API name of the module containing the record. |
| `<record_id>` | NUMBER | ID of the record to attach the file to. |
| `<file_object>` | FILE | The file to attach. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

## Example

```
file_object = invokeUrl
[
    url: "https://cdn.example.com/sample-brochure.pdf"
    type: GET
];
response = zoho.crm.attachFile("Leads", 4477000000012345, file_object, "crm_connection");
```

## Response

Success:
```json
{
  "code": "SUCCESS",
  "details": {
    "Modified_Time": "2024-03-28T10:30:00+05:30",
    "Modified_By": {"name": "John Smith", "id": "4477000000012001"},
    "Created_Time": "2024-03-28T10:30:00+05:30",
    "id": "4477000000013456",
    "Created_By": {"name": "John Smith", "id": "4477000000012001"}
  },
  "message": "attachment uploaded successfully",
  "status": "success"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid or non-existent record ID | `{"code": "INVALID_DATA", "details": {}, "message": "the related id given seems to be invalid", "status": "error"}` |
