# Create Record in Salesforce

Creates a record in a specified Salesforce module. Applicable only in Zoho Creator.

## Syntax

```
<variable> = salesforce.sales.create(<salesforce_connection>, <salesforce_module>, <data_map>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Salesforce. |
| `<salesforce_connection>` | TEXT | Name of the Salesforce connection. |
| `<salesforce_module>` | TEXT | Module where the record will be added. Applicable modules: Lead, Account, Contact, Case, Solution, Product, Campaign. |
| `<data_map>` | KEY-VALUE | Salesforce field names and their values for the new record. |

## Example

```
response = salesforce.sales.create("Salesforce", "Account", {"Name": "Zylker Corp", "BillingCity": "San Francisco", "Type": "Customer", "Industry": "Technology"});
```

## Response

Success:
```json
{
  "id": "00190000010xPIuAAM",
  "errors": "[]",
  "success": true
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid field value | `{"message": "Cannot deserialize instance of currency from VALUE_STRING value thousand at [line:1, column:2]", "errorCode": "JSON_PARSER_ERROR"}` |
