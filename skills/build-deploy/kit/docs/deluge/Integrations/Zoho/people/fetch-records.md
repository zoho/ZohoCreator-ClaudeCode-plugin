# Fetch Records

Fetches records from a specified Zoho People form. Optionally apply pagination and search criteria.

## Syntax

```
<response> = zoho.people.getRecords(<form_name>, <from_index>, <count>, <search_criteria>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the list of records fetched from Zoho People. |
| `<form_name>` | TEXT | Label name of the form to fetch records from. |
| `<from_index>` | NUMBER | Index of the first record to fetch. Indexing starts at 1. Default: 1. |
| `<count>` | NUMBER | Number of records to fetch. Maximum 200. Default: 20. |
| `<search_criteria>` | KEY-VALUE / LIST | Search condition(s) to filter records. Pass a single map for one condition or a list of maps for multiple. |
| `<connection>` | TEXT | Name of the Zoho People connection. |

### search_criteria keys

| Key | Data type | Mandatory | Description |
|-----|-----------|-----------|-------------|
| `searchField` | TEXT | Yes | Field label name to search on. |
| `searchOperator` | TEXT | Yes | Comparison operator (e.g., `Between`, `Contains`, `Greater_than_or_equal_to`). |
| `searchText` | TEXT | Yes | Value(s) to match. For range operators like `Between`, use `'value1;value2'`. |
| `searchCriteria` | TEXT | No | Logical operator chaining this condition with the previous one in list order. Allowed values: `AND`, `OR`. Default: `AND`. Applies only when conditions are passed as a list — e.g., `OR` then `AND` evaluates as `((cond1 OR cond2) AND cond3)`. |

## Example 1: Fetch all records

```deluge
response = zoho.people.getRecords("P_Department", 1, 20, {"":""}, "people_connection");
```

## Example 2: Range search

```deluge
search_map = {"searchField": "Dateofjoining", "searchOperator": "Between", "searchText": "01-Mar-2018;01-Mar-2019"};
response = zoho.people.getRecords("P_Employee", 1, 50, search_map, "people_connection");
```

## Example 3: Multiple conditions

```deluge
search_list = [
  {"searchField": "Experience", "searchOperator": "Greater_than_or_equal_to", "searchText": "5"},
  {"searchField": "Role", "searchOperator": "Contains", "searchText": "Manager", "searchCriteria": "OR"},
  {"searchField": "LocationName", "searchOperator": "Contains", "searchText": "Texas", "searchCriteria": "AND"}
];
response = zoho.people.getRecords("P_Employee", 1, 200, search_list, "people_connection");
```

## Response

Success:
```json
[
  {
    "Zoho_ID": "4163000000170001",
    "EmployeeID": "12311",
    "FirstName": "Richard",
    "LastName": "Patrick",
    "EmailID": "richard@zylker.com",
    "Role": "Team member",
    "Role.ID": "4163000000019635",
    "Employeestatus": "Inactive",
    "ApprovalStatus": "Approval Not Enabled",
    "CreatedTime": "1500373226190",
    "ModifiedTime": "1500373226190"
  }
]
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid form name | `7011` | Form name `<name>` is invalid |
