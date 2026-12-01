# Create Record

Adds a new record to a Zoho Cliq database. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Databases.CREATE`

## Syntax

```
<variable> = zoho.cliq.createRecord(<database_name>, <data_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<database_name>` | TEXT | Unique name of the database to add the record to. |
| `<data_map>` | KEY-VALUE | Record data to insert. Keys are the unique column names of the database and values are the data to store. Key-value types must match the column data types defined in the database. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Examples

### Static values

```deluge
response_map = zoho.cliq.createRecord("availabilitydatabase", {"name": "John", "empid": "1", "availability": "true"}, "ZohoCliq");
```

### Dynamic values (Bot message handler)

```deluge
response = Map();
dynamic_value = false;

if(message.equalsIgnoreCase("YES")) {
    dynamic_value = true;
}

text = zoho.cliq.createRecord("availabilitydatabase", {"name": "Shawn", "empid": "2", "availability": dynamic_value}, "ZohoCliq");
response.put("text", text);
return response;
```

## Response

Success:
```json
{
  "status": "SUCCESS",
  "url": "/api/v2/storages/availabilitydatabase/records",
  "object": {
    "empid": "1",
    "name": "John",
    "availability": true,
    "id": "17750000000002009"
  }
}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Incorrect database name | `platform_storage_database_not_found` | `{"status": "FAILURE", "message": "Uh-oh! Looks like availabilitydata does not exist."}` |
| Incorrect or non-existent field name | `platform_storage_column_not_exists` | `{"status": "FAILURE", "message": "The designation column does not exist."}` |
| Missing mandatory field | `platform_storage_required_field_value_missing` | `{"status": "FAILURE", "message": "You have to specify a value for the mandatory column empid"}` |
| Data type mismatch | `platform_storage_fields_invalid_value` | `{"status": "FAILURE", "message": "Invalid value given for field availability value yes."}` |
| Duplicate value in unique column | `platform_storage_unique_key_constraint_violated` | `{"status": "FAILURE", "message": "Looks like this record is a duplicate entry and hence cannot be added!"}` |
