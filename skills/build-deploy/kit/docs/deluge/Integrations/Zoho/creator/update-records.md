# Update Records in Zoho Creator

The **zoho.creator.updateRecords** task updates all records that satisfy the given criteria in a specified Zoho Creator application.

## Syntax

```
<variable> = zoho.creator.updateRecords(<owner_name>, <app_link_name>, <report_link_name>, <criteria>, <new_input_values>, <other_api_params>, <connection_link_name>);
```

### Parameters

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the details of the updated records. |
| `<owner_name>` | TEXT | Name of the owner of the app where records need to be updated. |
| `<app_link_name>` | TEXT | Link name of the application whose records need to be updated. |
| `<report_link_name>` | TEXT | Link name of the report whose records need to be updated. |
| `<criteria>` | TEXT | Condition that records must satisfy to be updated. To update all records, use `ID!=0` or `ID!=null`. String values must be enclosed in escaped double quotes (e.g., `Task_Name=="\"Service Task\""`). |
| `<new_input_values>` | KEY-VALUE | Input field values as a KEY-VALUE collection, where keys are field link names and values are the new input values. |
| `<other_api_params>` | KEY-VALUE | Other parameters supported by the Zoho Creator Update Records API. Provide an empty map `{}` to skip. |
| `<connection_link_name>` | TEXT | Link name of the Zoho OAuth connection (with appropriate scopes) created and connected to your Zoho Creator account. |

## Example 1: Update Records with Criteria

```deluge
// New record values
dataMap = {"Task_Name":"Priority Task"};

// Optional parameters
otherParams = {"message":true, "tasks":true};

response = zoho.creator.updateRecords("Shawn", "Task_Management", "All_Tasks", "(type.contains(\"Priority\"))", dataMap, otherParams, "creator_oauth_connection");
```

## Example 2: Update All Records

```deluge
// New record values
dataMap = {"Task_Name":"New Task"};

// Empty map to skip optional parameters
otherParams = {};

response = zoho.creator.updateRecords("Shawn", "Task_Management", "All_Tasks", "ID!=0", dataMap, otherParams, "creator_oauth_connection");
```

## Response

### Success

```json
{
  "result": [
    {
      "code": 3000,
      "data": {
        "ID": "3893272000000038043"
      },
      "message": "Data Updated Successfully"
    },
    {
      "code": 3000,
      "data": {
        "ID": "3893272000000038047"
      },
      "message": "Data Updated Successfully"
    }
  ],
  "code": 3000
}
```

### Failure

| Cause | Error Code | Response |
|-------|------------|----------|
| Invalid application name | 2892 | `{"message": "No application named <application_name> found. Please check and try again."}` |
| Invalid owner name | 1110 | `{"message": "No workspace named <owner_name> found. Please enter a valid workspace value."}` |
| Invalid report name | 2894 | `{"message": "No report named <report_link_name> found. Please check and try again."}` |
| No matching records | 3100 | `{"message": "No Data Available"}` |
