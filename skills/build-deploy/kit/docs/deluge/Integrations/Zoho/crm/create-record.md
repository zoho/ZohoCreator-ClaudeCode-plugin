# Create Record in Zoho CRM

Creates a new record in a specified Zoho CRM module.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.CREATE`

## Syntax

```
<variable> = zoho.crm.createRecord(<module_name>, <record_details>, <options_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, containing the created record's creation and modification details. |
| `<module_name>` | TEXT | API name of the Zoho CRM module where the record will be created. |
| `<record_details>` | KEY-VALUE | Map of field API names and their values for the new record. |
| `<options_map>` | KEY-VALUE | Additional options to control automation execution. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### options_map keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `trigger` | LIST | No | Automations to execute during creation: `"workflow"`, `"approval"`, `"blueprint"`, `"orchestration"`. Use `[]` to disable all. |
| `$approved` | BOOLEAN | No | Set to `false` to create the record in approval mode. |
| `lar_id` | TEXT | No | Assignment rule ID for automatic record assignment. |

## Example 1: Create a Lead

```
response = zoho.crm.createRecord("Leads", {"Company": "Zylker", "Last_Name": "Smith", "Phone": "+1 650 555 0100", "Email": "j.smith@zylker.com", "Country": "US"}, {}, "crm_connection");
```

## Example 2: Add a Note to a Lead

```
response = zoho.crm.createRecord("Notes", {"Parent_Id": "4477000000056789", "Note_Title": "Follow-up", "Note_Content": "Discussed pricing options with the client.", "$se_module": "Leads"}, {}, "crm_connection");
```

## Example 3: Create a Record in a Custom Module

```
response = zoho.crm.createRecord("Hotels", {"Name": "Grand Palace", "Phone": "+1 650 555 0200", "Email": "contact@grandpalace.com"}, {}, "crm_connection");
```

## Response

Success:
```json
{
  "Modified_Time": "2024-03-28T10:30:00+05:30",
  "Modified_By": {"name": "John Smith", "id": "4477000000012001"},
  "Created_Time": "2024-03-28T10:30:00+05:30",
  "id": "4477000000056789",
  "Created_By": {"name": "John Smith", "id": "4477000000012001"}
}
```
Failure:
| Cause | Response |
|-------|----------|
| Required field missing | `{"code": "MANDATORY_NOT_FOUND", "details": {"api_name": "Last_Name"}, "message": "required field not found", "status": "error"}` |
