# Upload Files to Zoho Recruit

Uploads and attaches a file to a record in Zoho Recruit.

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

## Example

```
response = zoho.recruit.uploadFile("1687000000056789", input.file, "Resume", "Candidates", "recruit_connection");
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
