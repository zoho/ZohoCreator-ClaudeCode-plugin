# Update Record in Salesforce

Updates a record in a specified Salesforce module using its record ID. Applicable only in Zoho Creator.

## Syntax

```
<variable> = salesforce.sales.update(<salesforce_connection>, <salesforce_module>, <record_ID>, <data_map>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Salesforce. |
| `<salesforce_connection>` | TEXT | Name of the Salesforce connection. |
| `<salesforce_module>` | TEXT | Module where the record will be updated. Applicable modules: Lead, Account, Contact, Case, Solution, Product, Campaign. |
| `<record_ID>` | TEXT | ID of the record to update. |
| `<data_map>` | KEY-VALUE | Salesforce field names and their updated values. |

## Example

```
response = salesforce.sales.update("Salesforce", "Account", "00190000010xPIuAAM", {"AnnualRevenue": 1500000, "Industry": "Technology"});
```

## Response

Success:
```json
{
  "done": true
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid field value | `{"message": "Cannot deserialize instance of currency from VALUE_STRING value thousand at [line:1, column:2]", "errorCode": "JSON_PARSER_ERROR"}` |
