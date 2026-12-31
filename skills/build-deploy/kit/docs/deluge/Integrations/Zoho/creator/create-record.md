# Create Record in Zoho Creator

The **zoho.creator.createRecord** task adds one or more records to a specified Zoho Creator form with the given input field values. Up to **200** records can be added in a single call.

## Syntax

```
<variable> = zoho.creator.createRecord(<owner_name>, <app_link_name>, <form_link_name>, <input_values>, <other_params>, <connection>);
```

To create a record in the development environment, use `<app_link_name-development>` in place of `<app_link_name>`.

### Parameters

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the details of the records created. |
| `<owner_name>` | TEXT | Name of the owner of the app where records will be created. |
| `<app_link_name>` | TEXT | Link name of the application where records will be created. |
| `<form_link_name>` | TEXT | Link name of the form where records will be created. |
| `<input_values>` | KEY-VALUE / LIST | KEY-VALUE collection with field link names as keys and their input values to create a single record. For multiple records, supply a LIST of such KEY-VALUE collections (max 200 records). |
| `<other_params>` | KEY-VALUE | Other parameters supported by the Zoho Creator Add Records API. Provide an empty map `{}` to skip. |
| `<connection>` | TEXT | Link name of the Zoho OAuth connection (with appropriate scopes) created and connected to your Zoho Creator account. |

## Example 1: Create a Single Record

```deluge
// Input record values
dataMap = {"Task_Name":"Priority Task", "Task_Description":"Configure the new toaster"};

// Empty map to skip the other_params parameter
otherParams = {};

response = zoho.creator.createRecord("Shawn", "Task_Management", "Tasks", dataMap, otherParams, "creator_oauth_connection");
```

## Example 2: Create Multiple Records

```deluge
record1 = {"Task_Name":"Priority Task", "Task_Description":"Configure the new toaster"};
record2 = {"Task_Name":"Support Ticket 1", "Task_Description":"Toaster configurations"};

records_list = List();
records_list.add(record1);
records_list.add(record2);

otherParams = {};

response = zoho.creator.createRecord("Shawn", "Task_Management", "Tasks", records_list, otherParams, "creator_oauth_connection");
```

## Response

### Success

```json
{
  "code": 3000,
  "data": {
    "ID": "3893272000000191003"
  },
  "message": "Data Added Successfully"
}
```

### Failure

| Cause | Error Code | Response |
|-------|------------|----------|
| Incorrect or non-existent application name | 2892 | `{"message": "No application named <application_name> found. Please check and try again."}` |
| Incorrect owner name | 1110 | `{"message": "No workspace named <owner_name> found. Please enter a valid workspace value."}` |
| Incorrect or non-existent form name | 2894 | `{"message": "No form named <form_link_name> found. Please check and try again."}` |
