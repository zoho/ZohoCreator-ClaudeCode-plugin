# Update Record in Zoho CRM

Updates the field values of a specific record in a Zoho CRM module using its record ID.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.WRITE`

## Syntax

```
<variable> = zoho.crm.updateRecord(<module_name>, <record_ID>, <record_value>, <options_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, containing the record's creation and modification details. |
| `<module_name>` | TEXT | API name of the Zoho CRM module where the record will be updated. |
| `<record_ID>` | NUMBER | ID of the record to update. |
| `<record_value>` | KEY-VALUE | Map of field API names and their updated values. |
| `<options_map>` | KEY-VALUE | Additional options to control automation execution. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### options_map keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `trigger` | LIST | No | Automations to execute during update: `"workflow"`, `"approval"`, `"blueprint"`, `"orchestration"`. Use `[]` to disable all. |
| `$append_values` | KEY-VALUE | No | Controls multi-select picklist behavior. Keys are field API names; values are `true` (append) or `false` (replace). |
| `apply_feature_execution` | LIST | No | Triggers layout rules or validation rules during update. |
| `skip_feature_execution` | LIST | No | Skips cadences execution. Pass `"cadences"` as the value. |

## Example

```
response = zoho.crm.updateRecord("Leads", 4477000000056789, {"Company": "Zylker Corp", "Last_Name": "Smith", "Email": "j.smith@zylker.com"}, {}, "crm_connection");
```

## Response

Success:
```json
{
  "Modified_Time": "2024-03-28T10:30:00+05:30",
  "Modified_By": {"name": "John Smith", "id": "4477000000012001"},
  "Created_Time": "2024-03-28T09:00:00+05:30",
  "id": "4477000000056789",
  "Created_By": {"name": "John Smith", "id": "4477000000012001"}
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid or non-existent record ID | `{"code": "INVALID_DATA", "details": {}, "message": "the id given seems to be invalid", "status": "error"}` |
| Invalid module name | `{"code": "INVALID_MODULE", "details": {}, "message": "the module name given seems to be invalid", "status": "error"}` |
