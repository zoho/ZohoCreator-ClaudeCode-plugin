# Search Records in Zoho Recruit

Searches for records in a specified Zoho Recruit module based on a field condition.

## Syntax

```
<variable> = zoho.recruit.searchRecords(<module_name>, <searchCondition>, <fromIndex>, <toIndex>, <selectColumns>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | LIST | Response returned by Zoho Recruit. |
| `<module_name>` | TEXT | Module in which records will be searched. Applicable modules: Candidates, JobOpenings, Contacts, Clients, Interviews, Custom Module. |
| `<searchCondition>` | TEXT | Search condition in the format `"fieldName\|operator\|value"`. The value is case-insensitive. |
| `<fromIndex>` | NUMBER | Starting index of the records to retrieve. |
| `<toIndex>` | NUMBER | Ending index of the records to retrieve. If the range exceeds 200, only the first 200 records are returned. |
| `<selectColumns>` | TEXT | Comma-separated field names enclosed in brackets — e.g., `"(Last Name,Email)"`. Use `"ALL"` to fetch all fields. |
| `<connection>` | TEXT | Link name of the Zoho Recruit connection. |

## Example

```
response = zoho.recruit.searchRecords("Candidates", "Email|=|j.smith@zylker.com", 1, 10, "(Last Name,Email,Mobile)", "recruit_connection");
```

## Response

Success:
```json
{
  "CANDIDATEID": "1687000000056789",
  "Last Name": "Smith",
  "Email": "j.smith@zylker.com",
  "Mobile": "+1 650 555 0100"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid parameter value | `{"message": "Invalid parameter value", "code": "4832"}` |
