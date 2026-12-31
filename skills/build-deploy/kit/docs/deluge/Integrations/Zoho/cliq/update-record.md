# Update Record

Updates field values of a specific record in a Zoho Cliq database using its record ID. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Databases.UPDATE`

## Syntax

```
<variable> = zoho.cliq.updateRecord(<database_name>, <record_ID>, <values_map>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<database_name>` | TEXT | Unique name of the database containing the record. |
| `<record_ID>` | NUMBER | ID of the record to update. |
| `<values_map>` | KEY-VALUE | New values to update, with column names as keys. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Examples

### Static values

```deluge
response_map = zoho.cliq.updateRecord("availabilitydatabase", 17750000000002009, {"availability": false}, "ZohoCliq");
```

### Dynamic values (Bot message handler)

```deluge
response = Map();
dynamic_value = false;

if(message.equalsIgnoreCase("YES")) {
    dynamic_value = true;
}

text = zoho.cliq.updateRecord("availabilitydatabase", 17750000000002423, {"availability": dynamic_value}, "ZohoCliq");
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
    "name": "Hanna",
    "availability": false,
    "id": "17750000000002009"
  }
}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Incorrect database name | `platform_storage_database_not_found` | `{"status": "FAILURE", "message": "Uh-oh! Looks like availabilitydata does not exist."}` |
| Incorrect record ID | `platform_storage_record_not_exists` | `{"status": "FAILURE", "message": "No record found for this id"}` |
