# Get Records from Zoho CRM

Fetches records from a specified Zoho CRM module with optional pagination and query parameters.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.READ`

## Syntax

```
<variable> = zoho.crm.getRecords(<module_name>, <page>, <per_page>, <query_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM containing the fetched records with field API names as keys. |
| `<module_name>` | TEXT | API name of the Zoho CRM module to fetch records from. |
| `<page>` | NUMBER | Page number for pagination. Default: 1. |
| `<per_page>` | NUMBER | Number of records per page. Default: 200. |
| `<query_value>` | KEY-VALUE | Additional query parameters. Use `{"": ""}` to ignore. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### query_value keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `fields` | TEXT | Yes | Comma-separated field API names to retrieve (up to 50). |
| `sort_order` | TEXT | No | Sort direction: `"asc"` or `"desc"`. Default: `"desc"`. |
| `sort_by` | TEXT | No | Sort field: `"id"`, `"Created_Time"`, or `"Modified_Time"`. Default: `"id"`. Cannot be used with `cvid`. |
| `converted` | TEXT | No | Filter converted records: `"true"`, `"false"`, or `"both"`. Default: `"false"`. |
| `cvid` | NUMBER | No | Custom view ID to filter records. Cannot be used with `sort_by`. |
| `page_token` | TEXT | No | Token from a previous response for pagination beyond 2000 records. |
| `territory_id` | NUMBER | No | Filter records by territory. |
| `include_child` | BOOLEAN | No | Include child territory records. Default: `false`. |
| `approval_state` | TEXT | No | Filter by approval status: `"approved"`, `"approval_process_pending"`, etc. |

## Example 1: Fetch Records with Sorting

```
response = zoho.crm.getRecords("Contacts", 1, 10, {"sort_order": "asc", "sort_by": "First_Name"}, "crm_connection");
```

## Example 2: Fetch Records from a Custom Module

```
response = zoho.crm.getRecords("Hotels", 1, 200, {"": ""}, "crm_connection");
```

## Response

Success:
```json
{
  "Owner": {"name": "John Smith", "id": "4477000000012001"},
  "Company": "Zylker",
  "Email": "j.smith@zylker.com",
  "Last_Name": "Smith",
  "id": "4477000000056789",
  "Created_Time": "2024-03-28T10:30:00+05:30",
  "Modified_Time": "2024-03-28T10:30:00+05:30"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid module name | `{"code": "INVALID_MODULE", "details": {}, "message": "the module name given seems to be invalid", "status": "error"}` |
