# Get Record by ID from Zoho Recruit

Fetches a specific record from a Zoho Recruit module using its record ID.

## Syntax

```
<variable> = zoho.recruit.getRecordbyId(<module_name>, <recordID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho Recruit. |
| `<module_name>` | TEXT | Module from which the record will be fetched. Applicable modules: Candidates, Job Openings, Contacts, Clients, Interviews, Custom Module. |
| `<recordID>` | NUMBER | ID of the record to fetch. |
| `<connection>` | TEXT | Link name of the Zoho Recruit connection. |

## Example

```
response = zoho.recruit.getRecordbyId("Candidates", 1687000000056789, "recruit_connection");
```

## Response

Success:
```json
{
  "Candidate ID": "ZR_26_CAND",
  "CANDIDATEID": "1687000000056789",
  "Last Name": "Smith",
  "Email": "j.smith@zylker.com",
  "Candidate Status": "New",
  "Source": "Added by User",
  "Created By": "John Smith",
  "Created Time": "2024-03-28 10:30:00",
  "Modified By": "John Smith",
  "Candidate Owner": "John Smith"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid record ID | `{"message": "Invalid ID", "code": "4600"}` |
| Invalid module name | `{"message": "Invalid module name", "code": "4103"}` |
