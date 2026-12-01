# Upsert Record in Zoho CRM

Updates an existing record if an ID is provided; creates a new record otherwise.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.WRITE` or `ZohoCRM.modules.{module_name}.CREATE`

## Syntax

```
<variable> = zoho.crm.upsert(<module>, <values>, <optional_data>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, containing the record's creation and modification details. |
| `<module>` | TEXT | API name of the module where the record will be created or updated. |
| `<values>` | KEY-VALUE | Field API names and their values. Include `id` to update an existing record. |
| `<optional_data>` | KEY-VALUE | Additional options to control automation execution. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### optional_data keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `trigger` | LIST | No | Automations to execute: `"workflow"`, `"approval"`, `"blueprint"`. Use `[]` to disable all. |
| `duplicate_check_fields` | LIST | No | Field API names to use for duplicate checking during upsert. |
| `$append_values` | KEY-VALUE | No | Controls multi-select picklist behavior. Keys are field API names; values are `true` (append) or `false` (replace). |
| `apply_feature_execution` | LIST | No | Triggers layout rules or validation rules. |

## Example 1: Create a New Record

```
response = zoho.crm.upsert("Leads", {"Last_Name": "Williams", "Company": "Zylker Tech"}, {}, "crm_connection");
```

## Example 2: Update an Existing Record

```
response = zoho.crm.upsert("Leads", {"id": "4477000000056789", "Last_Name": "Johnson", "Company": "Zylker Corp"}, {}, "crm_connection");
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
| Invalid or non-existent record ID | `{"code": "INVALID_DATA", "details": {}, "message": "the related id given seems to be invalid", "status": "error"}` |
