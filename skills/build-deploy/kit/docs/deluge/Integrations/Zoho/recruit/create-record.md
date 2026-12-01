# Add Record in Zoho Recruit

Creates a record in a specified Zoho Recruit module.

## Syntax

```
<response> = zoho.recruit.addRecord(<module_name>, <data_map>, <duplicate_check>, <workflow_trigger>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Response returned by Zoho Recruit. |
| `<module_name>` | TEXT | Module in which the record will be created. Applicable modules: Candidates, JobOpenings, Contacts, Clients, Interviews, Custom Module. |
| `<data_map>` | KEY-VALUE | Field names and their values for the new record. Field names must match Zoho Recruit standard fields. |
| `<duplicate_check>` | NUMBER | Duplicate handling: `0` adds as a new record, `1` throws an error if the record exists, `2` updates the record if it exists. |
| `<workflow_trigger>` | BOOLEAN | `true` triggers all configured workflows for the module; `false` skips workflow execution. |
| `<connection>` | TEXT | Link name of the Zoho Recruit connection. |

## Example

```
response = zoho.recruit.addRecord("Candidates", {"Last name": "Smith", "Email": "j.smith@zylker.com", "Mobile": "+1 650 555 0100", "Experience in years": "5", "Current Job Title": "Senior Developer"}, 0, false, "recruit_connection");
```

## Response

Success:
```json
{
  "message": "Record(s) added successfully",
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
| Mandatory field missing or incorrect | `{"message": "Unable to populate data, please check if mandatory value is entered correctly.", "code": "4401"}` |
