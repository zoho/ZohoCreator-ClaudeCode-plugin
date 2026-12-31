# Delete Record by ID

Deletes a record from a Zoho Cliq database using its record ID. Applicable to all Zoho services except Zoho Creator.

**Required scopes:** `ZohoCliq.Databases.DELETE`

## Syntax

```
<variable> = zoho.cliq.deleteRecord(<database_name>, <record_ID>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Zoho Cliq. |
| `<database_name>` | TEXT | Unique name of the database to delete the record from. |
| `<record_ID>` | NUMBER | ID of the record to delete. |
| `<connection>` | TEXT | Zoho Cliq connection name. |

## Example

```deluge
response_map = zoho.cliq.deleteRecord("availabilitydatabase", 17750000000002009, "ZohoCliq");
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
| Incorrect record ID | `platform_storage_record_not_exists_for_given_id` | `{"status": "FAILURE", "message": "No record found for the id 17750000000002009"}` |
