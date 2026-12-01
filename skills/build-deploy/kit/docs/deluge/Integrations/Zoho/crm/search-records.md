# Search Records in Zoho CRM

Searches for records in a specified Zoho CRM module using field criteria or value-based filters.

**Required scope:** `ZohoCRM.modules.ALL` or `ZohoCRM.modules.{module_name}.READ`

## Syntax

```
<variable> = zoho.crm.searchRecords(<module_name>, <criteria>, <page>, <per_page>, <search_value>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Zoho CRM containing the matched records, keyed by field API names. |
| `<module_name>` | TEXT | API name of the Zoho CRM module to search in. |
| `<criteria>` | TEXT | Search condition in the format `(FieldAPIName:operator:value)`. Operators: `equals`, `starts_with`. Combine up to 10 conditions using `and`. Example: `(Email:equals:j.smith@zylker.com)`. |
| `<page>` | NUMBER | Page number for paginated results. Default: 1. |
| `<per_page>` | NUMBER | Number of records per page. Default: 200. |
| `<search_value>` | KEY-VALUE | Additional filter parameters. Use `{"": ""}` to ignore. See keys below. |
| `<connection>` | TEXT | Name of the Zoho CRM connection. Not applicable in Zoho Creator. |

### search_value keys

| Key | Data Type | Required | Description |
|-----|-----------|----------|-------------|
| `converted` | TEXT | No | Filter by conversion status: `"true"`, `"false"`, or `"both"`. Default: `"false"`. |
| `approved` | TEXT | No | Filter by approval status: `"true"`, `"false"`, or `"both"`. Default: `"true"`. |

## Example 1: Search by Email in a Custom Module

```
response = zoho.crm.searchRecords("CustomModule1", "(Email:equals:j.smith@zylker.com)", 1, 200, {"": ""}, "crm_connection");
```

## Example 2: Search Accounts by Name Prefix

```
response = zoho.crm.searchRecords("Accounts", "(Account_Name:starts_with:Zyl)", 1, 200, {"": ""}, "crm_connection");
```

## Response

Success:
```json
{
  "Owner": {"name": "John Smith", "id": "4477000000012001"},
  "Account_Name": "Zylker Corp",
  "Account_Type": "Customer",
  "Phone": "+1 650 555 0100",
  "Email": "contact@zylker.com",
  "Industry": "Technology",
  "id": "4477000000056789",
  "Created_Time": "2024-03-28T10:30:00+05:30"
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid module name | `{"code": "INVALID_MODULE", "details": {}, "message": "the module name given seems to be invalid", "status": "error"}` |
| Invalid search parameter | `{"code": "INVALID_QUERY", "details": {"reason": "invalid operator found", "api_name": "id", "operator": "="}, "message": "invalid query formed", "status": "error"}` |
