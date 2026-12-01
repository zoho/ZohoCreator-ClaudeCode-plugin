# Fetch Records from Salesforce

Fetches records from a specified Salesforce module using criteria and field selection. Applicable only in Zoho Creator.

## Syntax

```
<variable> = salesforce.sales.getRecords(<salesforce_connection>, <salesforce_module>, <criteria>, <selectColumns>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Salesforce. |
| `<salesforce_connection>` | TEXT | Name of the Salesforce connection. |
| `<salesforce_module>` | TEXT | Module from which records will be fetched. Applicable modules: Lead, Account, Contact, Case, Solution, Product, Campaign. |
| `<criteria>` | TEXT | Filter condition in the format `"<field> = '<value>'"`. Example: `"Name = 'Zylker Corp'"`. |
| `<selectColumns>` | LIST | Field names to include in the fetched records. |

## Example

```
response = salesforce.sales.getRecords("Salesforce", "Account", "Name = 'Zylker Corp'", {"Name", "Id", "Industry"});
```

## Response

Success:
```json
{
  "done": true,
  "totalSize": 1,
  "records": [{"Name": "Zylker Corp", "Id": "00190000010xPIuAAM", "Industry": "Technology"}]
}
```
Failure:
| Cause | Response |
|-------|----------|
| Malformed query | `{"message": "SELECT * FROM Account where Name='John' ^ ERROR at Row:1:Column:7 unexpected token: '*'", "errorCode": "MALFORMED_QUERY"}` |
