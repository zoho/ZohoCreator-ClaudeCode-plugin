# Fetch Record By ID

Fetches a specific record from a Zoho People form using the record ID.

## Syntax

```
<response> = zoho.people.getRecordById(<form_name>, <record_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho People with details of the fetched record. |
| `<form_name>` | TEXT | Label name of the form from which the record will be fetched. |
| `<record_id>` | NUMBER | ID of the record to fetch. |
| `<connection>` | TEXT | Name of the Zoho People connection. |

## Example

```deluge
response = zoho.people.getRecordById("P_Employee", 4163000000170001, "people_connection");
```

## Response

Success:
```json
{
  "Zoho_ID": "4163000000170001",
  "EmployeeID": "12311",
  "FirstName": "Richard",
  "LastName": "Patrick",
  "EmailID": "richard@zylker.com",
  "Employeestatus": "Inactive",
  "Role": "Team member",
  "Role.ID": "4163000000019635",
  "Department": "",
  "Designation": "",
  "Reporting_To": "",
  "Dateofjoining": "",
  "Date_of_birth": "",
  "Photo": "https://contacts.zoho.com/file?ID=-1&fs=thumb",
  "Photo_downloadUrl": "https://contacts.zoho.com/file?ID=-1&fs=thumb",
  "ApprovalStatus": "Approval Not Enabled",
  "CreatedTime": "1500373226190",
  "ModifiedTime": "1500373226190",
  "tabularSections": "{\"Education\":[...],\"Work experience\":[...],\"Dependent\":[...]}"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid form name | `7011` | Form name `<name>` is invalid |
| Invalid / non-existent record ID | `7049` | No record available with the specified record ID |
