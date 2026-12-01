# Upload Document to Zoho Recruit

Uploads a file and attaches it to a record in Zoho Recruit. Available only in Zoho Creator.

## Syntax

```
<variable> = zoho.recruit.uploadFile(<record_ID>, <file>, <type>, <module_name>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Recruit. |
| `<record_ID>` | TEXT | ID of the record to attach the file to. |
| `<file>` | FILE | The file to attach. Maximum size: 20 MB. |
| `<type>` | TEXT | Type of file: `"Resume"` or `"Others"`. |
| `<module_name>` | TEXT | Module where the file will be attached. Applicable modules: Candidates, Job Openings, Contacts, Clients, Interviews, Custom Module. |
| `<connection>` | TEXT | Link name of the Zoho Recruit connection. |

## Example 1: Upload from Zoho Creator file field

```
response = zoho.recruit.uploadFile("1687000000056789", input.file, "Others", "Candidates", "recruit_connection");
```

## Example 2: Upload file fetched from a URL

```
file = invokeUrl
[
    url: "https://cdn.example.com/resume-john-smith.pdf"
    type: GET
];
response = zoho.recruit.uploadFile("1687000000056789", file, "Resume", "Candidates", "recruit_connection");
```

## Response

Success:
```json
{
  "message": "File has been attached successfully",
  "Created Time": "2024-03-28 10:30:00",
  "Modified By": "John Smith",
  "Id": "1687000000056789",
  "Modified Time": "2024-03-28 10:30:00",
  "Created By": "John Smith"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid record ID | `{"message": "Invalid ID", "code": "4600"}` |
