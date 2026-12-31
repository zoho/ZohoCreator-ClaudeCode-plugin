# Delete Records

Deletes records from a Zoho Cliq database based on specified criteria. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Databases.DELETE`

## Syntax

```
<variable> = zoho.cliq.deleteRecords(<database_name>, <query_text>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<database_name>` | TEXT | Unique name of the database to delete records from. |
| `<query_text>` | TEXT | Criteria specifying which records to delete (e.g., `fieldName==value`). |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Examples

### Static criteria

```deluge
response_map = zoho.cliq.deleteRecords("availabilitydatabase", "availability==false", "ZohoCliq");
```

### Dynamic criteria (Bot message handler)

```deluge
response = Map();
query_text = "name==" + message;
response_map = zoho.cliq.deleteRecords("availabilitydatabase", query_text, "ZohoCliq");
response.put("text", response_map);
return response;
```

## Response

Success:
```json
{"status": "SUCCESS"}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Incorrect database name | `platform_storage_database_not_found` | `{"status": "FAILURE", "message": "Uh-oh! Looks like availabilitydata does not exist."}` |
