# Create Records in Bulk in Zoho CRM

Creates up to 100 records simultaneously in a specified Zoho CRM module.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.CREATE`

## Syntax

```
<variable> = zoho.crm.bulkCreate(<module_name>, <records_value>, <options_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, including the status and IDs of created records. |
| `<module_name>` | TEXT | API name of the CRM module where records will be added (e.g., `"Leads"`). |
| `<records_value>` | LIST | List of key-value maps, where each map contains field API names and their values for a record. |
| `<options_map>` | KEY-VALUE | Additional options to control automation execution. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### options_map keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `trigger` | LIST | No | Automations to execute during creation: `"workflow"`, `"approval"`, `"blueprint"`, `"orchestration"`. Use `[]` to disable all. |
| `$approved` | BOOLEAN | No | Set to `false` to create records in approval mode. |
| `lar_id` | TEXT | No | Assignment rule ID for automatic record assignment. |
| `apply_feature_execution` | LIST | No | Triggers layout rules or validation rules. |
| `skip_feature_execution` | LIST | No | Skips cadences execution. Pass `"cadences"` as the value. |

## Example

```
createList = List();
recordMap1 = {"Company": "Zylker", "Last_Name": "Smith", "First_Name": "John", "Email": "j.smith@zylker.com"};
recordMap2 = {"Company": "Tycoon Tech", "Last_Name": "Brown", "First_Name": "Rachel", "Email": "r.brown@tycoon.com"};
createList.add(recordMap1);
createList.add(recordMap2);
response = zoho.crm.bulkCreate("Leads", createList, {}, "crm_connection");
```

## Response

Success:
```json
{
  "code": "SUCCESS",
  "details": {
    "Modified_Time": "2024-03-28T10:30:00+05:30",
    "Modified_By": {"name": "John Smith", "id": "4477000000012001"},
    "Created_Time": "2024-03-28T10:30:00+05:30",
    "id": "4477000000056789",
    "Created_By": {"name": "John Smith", "id": "4477000000012001"}
  },
  "message": "record added",
  "status": "success"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Required field missing | `{"code": "MANDATORY_NOT_FOUND", "details": {"api_name": "Last_Name"}, "message": "required field not found", "status": "error"}` |
