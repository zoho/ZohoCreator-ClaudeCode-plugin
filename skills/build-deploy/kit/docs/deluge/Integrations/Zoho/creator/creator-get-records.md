# Get Records

The **zoho.creator.getRecords** task fetches records from a specified report of a Zoho Creator application based on the given criteria, pagination, and connection settings. A maximum of 200 records can be fetched per call.

## Syntax

```
<variable> = zoho.creator.getRecords(<owner_name>, <app_link_name>, <report_link_name>, <criteria>, <from_index>, <limit>, <connection_link_name>);
```

### Parameters

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the returned response. |
| `<owner_name>` | TEXT | Name of the owner of the app from which records are fetched. |
| `<app_link_name>` | TEXT | Link name of the application. |
| `<report_link_name>` | TEXT | Link name of the report from which records are fetched. |
| `<criteria>` | TEXT | Condition to filter records. Use empty text `""` to fetch all records. String values must be enclosed in escaped double quotes (e.g., `Task_Name=="\"Service Task\""`). |
| `<from_index>` | NUMBER | Starting index of records to fetch (1-based). |
| `<limit>` | NUMBER | Number of records to fetch (maximum 200). |
| `<connection_link_name>` | TEXT | Link name of the Zoho OAuth connection with appropriate scopes. |

## Example 1: Fetch records from the specified report

```deluge
response = zoho.creator.getRecords("Shawn", "Task_Management", "All_Tasks", "", 1, 200, "creator_oauth_connection");
```

## Example 2: Search using criteria

```deluge
response = zoho.creator.getRecords("Shawn", "Task_Management", "All_Tasks", "Task_Name == \"Service Task\"", 1, 200, "creator_oauth_connection");
```

## Example 3: Fetch first 100 records

```deluge
response = zoho.creator.getRecords("Shawn", "Task_Management", "All_Tasks", "", 1, 100, "creator_oauth_connection");
```

## Example 4: Search using criteria with a lookup field

Here, `Department` is the link name of the lookup form, and `Name` is the link name of the field in the `Department` form.

```deluge
response = zoho.creator.getRecords("Tony", "Employee_Management", "All_Employees", "Department.Name == \"Electrical\"", 1, 200, "creator_oauth_connection");
```

## Response

### Success

```json
{
  "code": 3000,
  "data": [
    {
      "Task_Name": "Priority Task",
      "Task_Description": "Install the new air conditioner",
      "ID": "3605445000000075003"
    },
    {
      "Task_Name": "Support Ticket 1",
      "Task_Description": "Toaster configurations",
      "ID": "3605445000000065010"
    }
  ]
}
```

### Failure

| Cause | Error Code | Response |
|-------|------------|----------|
| Incorrect or non-existent application name | 2892 | `{"message": "No application named <application_name> found. Please check and try again."}` |
| Incorrect owner name | 1110 | `{"message": "No workspace named <owner_name> found. Please enter a valid workspace value."}` |
| Incorrect or non-existent report name | 2894 | `{"message": "No report named <report_link_name> found. Please check and try again."}` |
