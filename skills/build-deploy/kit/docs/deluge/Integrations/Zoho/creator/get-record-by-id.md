# Get Record by ID

The **zoho.creator.getRecordById** task retrieves a specific record by its ID from a specified Zoho Creator application.

## Syntax

```
<variable> = zoho.creator.getRecordById(<owner_name>, <app_link_name>, <report_link_name>, <record_id>, <connection_link_name>);
```

### Parameters

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the details of the record fetched. |
| `<owner_name>` | TEXT | Name of the owner of the app from which the record needs to be fetched. |
| `<app_link_name>` | TEXT | Link name of the application from which the record needs to be fetched. |
| `<report_link_name>` | TEXT | Link name of the report from which the record needs to be fetched. |
| `<record_id>` | NUMBER | ID of the record that needs to be fetched. Use the **zoho.creator.getRecords** task to fetch record IDs. |
| `<connection_link_name>` | TEXT | Link name of the Zoho OAuth 2 connection with appropriate scopes. |

## Example

```deluge
response = zoho.creator.getRecordById("Shawn", "Task_Management", "All_Tasks", 60210000000020007, "creator_oauth_connection");
```

## Response

### Success

```json
{
  "code": 3000,
  "data": {
    "Task_Name": "Priority Task",
    "Task_Description": "Install the new air conditioner",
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
