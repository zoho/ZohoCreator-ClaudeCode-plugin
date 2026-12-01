# Update Related Record in Zoho CRM

Updates a record in a submodule that is related to a parent module record in Zoho CRM.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.UPDATE`

## Syntax

```
<variable> = zoho.crm.updateRelatedRecord(<sub_module>, <sub_module_record_id>, <parent_module>, <parent_module_record_id>, <values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM, containing the record's creation and modification details. |
| `<sub_module>` | TEXT | API name of the submodule where the record will be updated. |
| `<sub_module_record_id>` | NUMBER | ID of the submodule record to update. |
| `<parent_module>` | TEXT | API name of the parent module. |
| `<parent_module_record_id>` | NUMBER | ID of the parent module record. |
| `<values>` | KEY-VALUE | Field API names and their updated values for the submodule record. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### values keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `id` | TEXT | Yes | Unique ID of the related record to update. |
| (module-specific fields) | Various | No | Field API names and values specific to the submodule being updated. |

## Example

```
response = zoho.crm.updateRelatedRecord("Price_Books", 4477000000056800, "Products", 4477000000056789, {"list_price": 299}, "crm_connection");
```

## Response

Success:
```json
{
  "Modified_Time": "2024-03-28T10:30:00+05:30",
  "Modified_By": {"name": "John Smith", "id": "4477000000012001"},
  "Created_Time": "2024-03-28T09:00:00+05:30",
  "id": "4477000000056800",
  "Created_By": {"name": "John Smith", "id": "4477000000012001"}
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid or non-existent record ID | `{"code": "INVALID_DATA", "details": {}, "message": "the related id given seems to be invalid", "status": "error"}` |
