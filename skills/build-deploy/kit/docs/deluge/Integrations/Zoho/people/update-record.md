# Update Record

Updates a record in a specified Zoho People form. The `<new_values>` parameter must include the key `recordid` with the ID of the record to update.

## Syntax

```
<response> = zoho.people.update(<form_name>, <new_values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho People with details of the updated record. |
| `<form_name>` | TEXT | Label name of the form containing the record to update. |
| `<new_values>` | KEY-VALUE | New field values. Must include `recordid` with the ID of the record to update. |
| `<connection>` | TEXT | Name of the Zoho People connection. |

## Example

```deluge
param_map = {"recordid": "4163000000170001", "Tags": "Technical Support"};
response = zoho.people.update("P_Employee", param_map, "people_connection");
```

## Response

Success:
```json
{
  "result": "{\"pkId\":\"4163000000170001\",\"message\":\"Successfully Updated\"}"
}
```

Failure:

| Cause | Error Code | Message |
|-------|------------|---------|
| Invalid form name | `7011` | Form name `<name>` is invalid |
| Invalid record ID | `7039` | Permission denied to edit record |
| Missing `recordid` key | `7204` | Wrong datatype for the Parameter Input |
