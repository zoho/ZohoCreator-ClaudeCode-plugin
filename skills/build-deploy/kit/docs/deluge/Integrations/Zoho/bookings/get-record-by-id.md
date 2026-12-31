# Get Record By ID

Fetches a specific record from a Zoho Bookings module using its ID.

## Syntax

```
<response> = zoho.bookings.getRecordById(<module>, <record_id>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Bookings with details of the fetched record. |
| `<module>` | TEXT | Module to fetch the record from. Allowed values: `Resources`, `Staff`, `Workspaces`, `Services`. |
| `<record_id>` | NUMBER | ID of the record to fetch. |
| `<connection>` | TEXT | Name of the Zoho OAuth connection. |

## Example

```deluge
response = zoho.bookings.getRecordById("services", 3883482176007032, "bookings_oauth_connection");
```

## Response

Success:
```json
{
  "response": {
    "returnvalue": {
      "data": [
        {
          "id": "3883482176007032",
          "name": "Technical counseling",
          "duration": "60 mins",
          "buffertime": "10 mins",
          "price": "1500",
          "currency": "INR"
        }
      ]
    },
    "status": "success"
  }
}
```

Failure:

| Cause | Message |
|-------|---------|
| Invalid record ID | There is no active service for the criteria |
