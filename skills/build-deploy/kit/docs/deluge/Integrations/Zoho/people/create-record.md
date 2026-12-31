# Create Record

Creates a record in a specified Zoho People form. Works for both standard and custom forms.

## Syntax

```
<response> = zoho.people.create(<form_name>, <record_values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the ID of the created record and the status of the task. |
| `<form_name>` | TEXT | Label name of the form in which the record will be created. |
| `<record_values>` | KEY-VALUE | Values of the new record. Keys are the label names of the fields in the specified form. |
| `<connection>` | TEXT | Name of the Zoho People connection. |

## Example

```deluge
values_map = {"EmployeeID": "12311", "FirstName": "Richard", "LastName": "Patrick", "EmailID": "richard@zylker.com"};
response = zoho.people.create("P_Employee", values_map, "people_connection");
```

## Response

Success:
```json
{
  "result": {
    "pkId": "105893000000216001",
    "message": "Successfully Added"
  }
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Duplicate value for a field | `7051` | Duplicate value present for `<field>` |
| Invalid form name | `7011` | Form name `<name>` is invalid |
