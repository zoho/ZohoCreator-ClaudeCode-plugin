# Fetch Record by ID

Fetches a specific record from a Zoho Cliq database using its record ID. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Cliqdb.READ`

## Syntax

```
<variable> = zoho.cliq.getRecordById(<database_name>, <record_ID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<database_name>` | TEXT | Unique name of the database to fetch the record from. |
| `<record_ID>` | NUMBER | ID of the record to fetch. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Example

```deluge
response_map = zoho.cliq.getRecordById("availabilitydatabase", 17750000000002009, "ZohoCliq");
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
    "availability": true,
    "id": "17750000000002009"
  }
}
```

Failure:

| Cause | Code | Response |
|-------|------|----------|
| Incorrect database name | `platform_storage_database_not_found` | `{"status": "FAILURE", "message": "Uh-oh! Looks like availabilitydata does not exist."}` |
| Incorrect record ID | `platform_storage_record_not_exists` | `{"status": "FAILURE", "message": "No record found for this id"}` |
