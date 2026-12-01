# Update Records in Bulk in Zoho CRM

Updates up to 100 records simultaneously in a specified Zoho CRM module.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.WRITE`

## Syntax

```
<variable> = zoho.crm.bulkUpdate(<module_name>, <records_value>, <options_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, including the status and updated record IDs. |
| `<module_name>` | TEXT | API name of the CRM module where records will be updated. |
| `<records_value>` | LIST | List of key-value maps. Each map must include the record `id` along with the fields to update. |
| `<options_map>` | KEY-VALUE | Additional options to control automation execution. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### records_value keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `id` | TEXT | Yes | Unique ID of the record to update. |
| `$append_values` | KEY-VALUE | No | Controls multi-select picklist behavior. Keys are field API names; values are `true` (append) or `false` (replace). |
| `apply_feature_execution` | LIST | No | Triggers layout rules or validation rules during update. |
| `skip_feature_execution` | LIST | No | Skips cadences execution. Pass `"cadences"` as the value. |

## Example

```
updateList = List();
recordMap1 = {"id": "4477000000056789", "Company": "Zylker Corp", "Email": "j.smith@zylker.com"};
recordMap2 = {"id": "4477000000056790", "Company": "Tycoon Industries", "Email": "r.brown@tycoon.com"};
updateList.add(recordMap1);
updateList.add(recordMap2);
response = zoho.crm.bulkUpdate("Leads", updateList, {}, "crm_connection");
```

## Response

Success:
```json
{
  "code": "SUCCESS",
  "details": {
    "Modified_Time": "2024-03-28T10:30:00+05:30",
    "Modified_By": {"name": "John Smith", "id": "4477000000012001"},
    "Created_Time": "2024-03-28T09:00:00+05:30",
    "id": "4477000000056789",
    "Created_By": {"name": "John Smith", "id": "4477000000012001"}
  },
  "message": "record updated",
  "status": "success"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Required field missing | `{"code": "MANDATORY_NOT_FOUND", "details": {"api_name": "Last_Name"}, "message": "required field not found", "status": "error"}` |
