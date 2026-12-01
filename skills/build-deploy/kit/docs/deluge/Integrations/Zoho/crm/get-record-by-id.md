# Fetch Record by ID from Zoho CRM

Fetches a specific record from a Zoho CRM module using its record ID.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.READ`

## Syntax

```
<variable> = zoho.crm.getRecordById(<module_name>, <record_ID>, <query_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, containing the record's field values keyed by their API names. |
| `<module_name>` | TEXT | API name of the Zoho CRM module to fetch the record from. |
| `<record_ID>` | NUMBER | ID of the record to fetch. |
| `<query_value>` | KEY-VALUE | Additional query parameters. Use `{"": ""}` to ignore. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Mandatory in Zoho Cliq; not applicable in Zoho Creator. |

### query_value keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `fields` | TEXT | No | Comma-separated field API names to retrieve. If omitted, all accessible fields are returned. |
| `approved` | TEXT | No | Filter by approval state: `"true"`, `"false"`, or `"both"`. |

## Example

```
response = zoho.crm.getRecordById("Leads", 4477000000056789, {"": ""}, "crm_connection");
```

## Response

Success:
```json
{
  "Owner": {"name": "John Smith", "id": "4477000000012001"},
  "Company": "Zylker",
  "Email": "j.smith@zylker.com",
  "Last_Name": "Smith",
  "First_Name": "John",
  "Phone": "+1 650 555 0100",
  "id": "4477000000056789",
  "Created_Time": "2024-03-28T10:30:00+05:30",
  "Modified_Time": "2024-03-28T10:30:00+05:30",
  "Lead_Status": "Not Contacted",
  "Country": "US"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid or non-existent record ID | `{"status": "failure"}` |
| Invalid module name | `{"code": "INVALID_MODULE", "details": {}, "message": "the module name given seems to be invalid", "status": "error"}` |
