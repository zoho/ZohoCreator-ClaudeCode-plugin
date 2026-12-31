# Get Records from Zoho Recruit

Fetches records from a specified Zoho Recruit module with pagination and sorting options. Up to 200 records can be retrieved per request.

## Syntax

```
<variable> = zoho.recruit.getRecords(<module_name>, <fromIndex>, <toIndex>, <selectColumns>, <sortColumnString>, <sortOrderString>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Recruit. |
| `<module_name>` | TEXT | Module from which records will be fetched. Applicable modules: Candidates, Job Openings, Contacts, Clients, Interviews, Custom Module. |
| `<fromIndex>` | NUMBER | Starting index of the records to retrieve. |
| `<toIndex>` | NUMBER | Ending index of the records to retrieve. If the range exceeds 200, only the first 200 records are returned. |
| `<selectColumns>` | TEXT | Comma-separated field names enclosed in brackets — e.g., `"(Last Name,Email,Mobile)"`. Use `"ALL"` to fetch all fields. |
| `<sortColumnString>` | TEXT | Field name to sort records by. |
| `<sortOrderString>` | TEXT | Sort order: `"asc"` for ascending, `"desc"` for descending. |
| `<connection>` | TEXT | Link name of the Zoho Recruit connection. |

## Example 1: Fetch All Fields

```
response = zoho.recruit.getRecords("Candidates", 0, 20, "ALL", "Last Name", "asc", "recruit_connection");
```

## Example 2: Fetch Specific Fields

```
response = zoho.recruit.getRecords("Candidates", 1, 4, "(Last Name,Email,Mobile)", "Email", "desc", "recruit_connection");
```

## Response

Success:
```json
{
  "CANDIDATEID": "1687000000056789",
  "Last Name": "Smith",
  "Email": "j.smith@zylker.com",
  "Mobile": "+1 650 555 0100",
  "Candidate Status": "New",
  "Candidate Owner": "John Smith",
  "Created Time": "2024-03-28 10:30:00"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid module name | `{"message": "Invalid module name", "code": "4103"}` |
