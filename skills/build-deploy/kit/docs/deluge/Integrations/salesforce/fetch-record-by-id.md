# Fetch Record by ID from Salesforce

Fetches a specific record from a Salesforce module using its record ID. Applicable only in Zoho Creator.

## Syntax

```
<variable> = salesforce.sales.getRecordById(<salesforce_connection>, <salesforce_module>, <record_ID>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Salesforce. |
| `<salesforce_connection>` | TEXT | Name of the Salesforce connection. |
| `<salesforce_module>` | TEXT | Module from which the record will be fetched. Applicable modules: Lead, Account, Contact, Case, Solution, Product, Campaign. |
| `<record_ID>` | TEXT | ID of the record to fetch. |

## Example

```
response = salesforce.sales.getRecordById("Salesforce", "Account", "00190000010xPIuAAM");
```

## Response

Success:
```json
{
  "Id": "00190000010xPIuAAM",
  "Name": "Zylker Corp",
  "BillingCity": "San Francisco",
  "Industry": "Technology",
  "AnnualRevenue": 1000000,
  "OwnerId": "00590000002l9KTAAY",
  "CreatedDate": "2024-03-28T10:30:00.000+0000",
  "LastModifiedDate": "2024-03-28T10:30:00.000+0000",
  "IsDeleted": false
}
```
Failure:
| Cause | Response |
|-------|----------|
| Malformed query | `{"message": "SELECT * FROM Account where Name='John' ^ ERROR at Row:1:Column:7 unexpected token: '*'", "errorCode": "MALFORMED_QUERY"}` |
