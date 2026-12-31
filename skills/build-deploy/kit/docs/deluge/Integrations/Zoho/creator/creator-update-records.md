# Update Record

The **zoho.creator.updateRecord** task updates a record identified by its ID in a specified Zoho Creator application.

## Syntax

```
<variable> = zoho.creator.updateRecord(<owner_name>, <app_link_name>, <report_link_name>, <record_id>, <new_input_values>, <other_api_params>, <connection_link_name>);
```

### Parameters

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the details of the updated record. |
| `<owner_name>` | TEXT | Name of the owner of the app where the record needs to be updated. |
| `<app_link_name>` | TEXT | Link name of the application where the record needs to be updated. |
| `<report_link_name>` | TEXT | Link name of the report containing the record to be updated. |
| `<record_id>` | NUMBER | ID of the record to be updated. Use the **zoho.creator.getRecords** task to fetch record IDs. |
| `<new_input_values>` | KEY-VALUE | Input field values as a KEY-VALUE collection, where keys are field link names and values are the new input values. |
| `<other_api_params>` | KEY-VALUE | Other parameters supported by the Zoho Creator Update Record By ID API. Provide an empty map `{}` to skip. |
| `<connection_link_name>` | TEXT | Link name of the Zoho OAuth connection (with appropriate scopes) created and connected to your Zoho Creator account. |

## Example

```deluge
// New record values
dataMap = {"Task_Name":"Priority Task"};

// Empty map to skip optional parameters
otherParams = {};

response = zoho.creator.updateRecord("Shawn", "Task_Management", "All_Tasks", 60210000000020007, dataMap, otherParams, "creator_oauth_connection");
```

## Response

### Success

```json
{
  "code": 3000,
  "data": {
    "ID": "60210000000020007"
  }
}
```

### Failure

| Cause | Error Code | Response |
|-------|------------|----------|
| Incorrect or non-existent application name | 2892 | `{"message": "No application named <application_name> found. Please check and try again."}` |
| Incorrect owner name | 1110 | `{"message": "No workspace named <owner_name> found. Please enter a valid workspace value."}` |
| Incorrect or non-existent report name | 2894 | `{"message": "No report named <report_link_name> found. Please check and try again."}` |
| Incorrect or non-existent record ID | 3100 | `{"message": "No Data Available"}` |
