# Search Records in Salesforce

Searches for records in Salesforce using a SOQL query. Applicable only in Zoho Creator.

## Syntax

```
<variable> = salesforce.sales.searchRecords(<salesforce_connection>, <criteria>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Response returned by Salesforce. |
| `<salesforce_connection>` | TEXT | Name of the Salesforce connection. |
| `<criteria>` | TEXT | SOQL query in the format: `"SELECT <fields> FROM <module> WHERE <field>='<value>'"`. |

## Example

```
response = salesforce.sales.searchRecords("Salesforce", "SELECT Name,Id FROM Account WHERE Industry='Technology'");
```

## Response

Success:
```json
{
  "done": true,
  "records": [
    {
      "Name": "Zylker Corp",
      "Id": "00190000010xPIuAAM",
      "attributes": {"type": "Account", "url": "/services/data/v20.0/sobjects/Account/00190000010xPIuAAM"}
    }
  ]
}
```
Failure:
| Cause | Response |
|-------|----------|
| Malformed query | `{"message": "SELECT * FROM Account where Name='John' ^ ERROR at Row:1:Column:7 unexpected token: '*'", "errorCode": "MALFORMED_QUERY"}` |
