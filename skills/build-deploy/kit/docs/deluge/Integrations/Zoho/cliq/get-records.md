# Fetch Records

Fetches records from a Zoho Cliq database based on specified criteria. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Cliqdb.READ`

## Syntax

```
<variable> = zoho.cliq.getRecords(<database_name>, <query_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<database_name>` | TEXT | Unique name of the database to fetch records from. |
| `<query_map>` | KEY-VALUE | Query parameters for filtering records. An empty map fetches all records. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

### query_map keys

| Key | Data type | Required | Description |
|-----|-----------|----------|-------------|
| `criteria` | TEXT | No | Filter condition in the format `fieldName==value`. Supported operators: `==`, `!=`, `<`, `>`, `<=`, `>=`. |

## Examples

### Static criteria

```deluge
response_map = zoho.cliq.getRecords("availabilitydatabase", {"criteria": "availability==true"}, "ZohoCliq");
```

### Dynamic criteria (Bot message handler)

```deluge
response = Map();
dynamic_value = false;

if(message.containsIgnoreCase("YES")) {
    dynamic_value = true;
}

query = "availability==" + dynamic_value;
text = zoho.cliq.getRecords("availabilitydatabase", {"criteria": query}, "ZohoCliq");
response.put("text", text);
return response;
```

## Response

Success:
```json
{
  "status": "SUCCESS",
  "url": "/api/v2/storages/availabilitydatabase/records",
  "list": [
    {"empid": "6", "name": "John", "availability": true, "id": "17750000000002431"},
    {"empid": "1", "name": "Hanna", "availability": true, "id": "17750000000002009"}
  ]
}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Incorrect database name | `platform_storage_database_not_found` | `{"status": "FAILURE", "message": "Uh-oh! Looks like availabilitydata does not exist."}` |
| Non-existent field name | `platform_storage_column_not_exists` | `{"status": "FAILURE", "message": "The designation column does not exist."}` |
| Data type mismatch | `platform_storage_fields_invalid_value` | `{"status": "FAILURE", "message": "Invalid value given for field empid value Austin."}` |
| Invalid operator | `platform_storage_invalid_criteria_operator` | `{"status": "FAILURE", "message": "Oops! Invalid operator specified for the criteria true"}` |
