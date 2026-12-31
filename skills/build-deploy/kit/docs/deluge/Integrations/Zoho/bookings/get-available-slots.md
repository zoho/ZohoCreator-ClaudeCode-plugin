# Get Available Slots

Fetches the list of available time slots for a specified service and staff member on a given date.

## Syntax

```
<response> = zoho.bookings.getAvailableSlots(<service_id>, <staff_id>, <date>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response with the list of available slots. |
| `<service_id>` | NUMBER | ID of the service whose available slots will be fetched. |
| `<staff_id>` | NUMBER | ID of the staff associated with the service. |
| `<date>` | TEXT | Date for which slots will be fetched in `'DD-MM-YYYY'` format. |
| `<connection>` | TEXT | Name of the Zoho OAuth connection. |

## Example

```deluge
response = zoho.bookings.getAvailableSlots(3883482176007032, 3883482176007008, '18-10-2024', "bookings_oauth_connection");
```

## Response

Success:
```json
{
  "response": {
    "returnvalue": {
      "reponse": true,
      "data": ["15:15", "15:30", "15:45", "16:00", "16:15", "16:30", "16:45"],
      "time_zone": "Asia/Calcutta"
    },
    "status": "success"
  }
}
```

Failure:

| Cause | Message |
|-------|---------|
| Invalid service ID | Service not found |
| Invalid staff / resource ID | Staff not found |
