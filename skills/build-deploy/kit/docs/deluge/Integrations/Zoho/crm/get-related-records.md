# Get Related Records from Zoho CRM

Fetches records from a submodule (related list) associated with a parent module record in Zoho CRM.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.READ`

## Syntax

```
<variable> = zoho.crm.getRelatedRecords(<relation_name>, <parent_module_name>, <record_id>, <page>, <per_page>, <query_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM containing the related records, keyed by their field API names. |
| `<relation_name>` | TEXT | API name of the submodule or related list (e.g., `"Notes"`). |
| `<parent_module_name>` | TEXT | API name of the parent module (e.g., `"Leads"`). |
| `<record_id>` | NUMBER | ID of the parent record whose related data is to be fetched. |
| `<page>` | NUMBER | Page number for pagination. Default: 1. |
| `<per_page>` | NUMBER | Number of records per page. Default: 200. |
| `<query_value>` | KEY-VALUE | Additional query parameters. Use `{"": ""}` to ignore. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Mandatory in Zoho Cliq; not applicable in Zoho Creator. |

### query_value keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `fields` | TEXT | Yes | Comma-separated field API names to retrieve. |
| `sort_order` | TEXT | No | Sort direction: `"asc"` or `"desc"`. Default: `"desc"`. |
| `sort_by` | TEXT | No | Sort field: `"id"`, `"Created_Time"`, or `"Modified_Time"`. Default: `"id"`. |
| `ids` | TEXT | No | Comma-separated IDs of specific related records to retrieve. |
| `page_token` | TEXT | No | Token from a previous response for pagination beyond 2000 records. |
| `converted` | TEXT | No | Filter converted records: `"true"`, `"false"`, or `"both"`. Default: `"false"`. |

## Example 1: Fetch Notes from a Lead

```
response = zoho.crm.getRelatedRecords("Notes", "Leads", 4477000000056789, 1, 200, {"": ""}, "crm_connection");
```

## Example 2: Fetch Events from a Custom Module with Pagination

```
response = zoho.crm.getRelatedRecords("Events", "Hotels", 4477000000056789, 1, 3, {"": ""}, "crm_connection");
```

## Response

Success:
```json
{
  "Owner": {"name": "John Smith", "id": "4477000000012001"},
  "Note_Title": "Follow-up",
  "Note_Content": "Discussed pricing options with the client.",
  "id": "4477000000056800",
  "Created_Time": "2024-03-28T10:30:00+05:30",
  "Modified_Time": "2024-03-28T10:30:00+05:30"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid module name | `{"code": "INVALID_MODULE", "details": {}, "message": "the module name given seems to be invalid", "status": "error"}` |
| Invalid record ID | `{"code": "INVALID_DATA", "details": {}, "message": "the id given seems to be invalid", "status": "error"}` |
