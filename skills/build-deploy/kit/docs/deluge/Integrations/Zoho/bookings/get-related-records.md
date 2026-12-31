# Get Related Records

Fetches records from a submodule related to a specified record in a parent module within Zoho Bookings.

## Syntax

```
<response> = zoho.bookings.getRelatedRecords(<module>, <parent_module>, <record_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Bookings with the list of related records. |
| `<module>` | TEXT | Submodule from which records will be fetched. Allowed values: `Services`, `Staffs`, `Resources`. |
| `<parent_module>` | TEXT | Parent module related to the submodule. Allowed values: `Services`, `Workspaces`. |
| `<record_id>` | NUMBER | ID of the record in the parent module. |
| `<connection>` | TEXT | Name of the Zoho OAuth connection. |

## Example

```deluge
response = zoho.bookings.getRelatedRecords("staffs", "services", 3883482176007032, "bookings_oauth_connection");
```

## Response

Success:
```json
{
  "response": {
    "returnvalue": {
      "data": [
        {"id": "3883482176007008", "name": "Hailee", "email": "hailee@zylker.com"},
        {"id": "3883482176007016", "name": "Shawn", "email": "shawn@zylker.com"}
      ]
    },
    "status": "success"
  }
}
```

Failure:

| Cause | Message |
|-------|---------|
| Invalid record ID | There is no active staff for the criteria |
