# Update Record in Zoho Recruit

Updates a record in a specified Zoho Recruit module using its record ID.

## Syntax

```
<variable> = zoho.recruit.updateRecord(<module_name>, <record_ID>, <data_map>, <workflow_trigger>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Recruit. |
| `<module_name>` | TEXT | Module in which the record will be updated. Applicable modules: Candidates, JobOpenings, Contacts, Clients, Interviews, Custom Module. |
| `<record_ID>` | NUMBER | ID of the record to update. |
| `<data_map>` | KEY-VALUE | Field names and their updated values. Field names must match Zoho Recruit standard fields. |
| `<workflow_trigger>` | BOOLEAN | `true` triggers all configured workflows for the module; `false` skips workflow execution. |
| `<connection>` | TEXT | Link name of the Zoho Recruit connection. |

## Example

```
response = zoho.recruit.updateRecord("Candidates", 1687000000056789, {"Email": "j.smith@zylker.com", "Current Job Title": "Lead Developer"}, false, "recruit_connection");
```

## Response

Success:
```json
{
  "CANDIDATEID": "1687000000056789",
  "Last Name": "Smith",
  "Email": "j.smith@zylker.com",
  "Candidate Status": "New",
  "Modified By": "John Smith",
  "Modified Time": "2024-03-28 10:30:00"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Mandatory field missing or incorrect | `{"message": "Unable to populate data, please check if mandatory value is entered correctly.", "code": "4401"}` |
| Invalid record ID | `{"message": "Invalid ID", "code": "4600"}` |
