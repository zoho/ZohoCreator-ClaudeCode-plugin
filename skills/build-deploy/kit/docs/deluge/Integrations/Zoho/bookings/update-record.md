# Update Record

Updates an appointment record in Zoho Bookings using its booking ID.

## Syntax

```
<response> = zoho.bookings.updateRecord(<module>, <record_id>, <new_values>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Bookings with details of the updated appointment. |
| `<module>` | TEXT | Module containing the record. Allowed value: `appointment`. |
| `<record_id>` | TEXT | Booking ID of the appointment to update. |
| `<new_values>` | KEY-VALUE | New values to apply. See keys below. |
| `<connection>` | TEXT | Name of the Zoho OAuth connection. |

### new_values keys

| Key | Data type | Mandatory | Description |
|-----|-----------|-----------|-------------|
| `action` | TEXT | Yes | New status. Allowed values: `completed`, `cancel`, `noshow`. |

## Example

```deluge
values_map = {"action": "completed"};
response = zoho.bookings.updateRecord("appointment", "#PA-00002", values_map, "bookings_oauth_connection");
```

## Response

Success:
```json
{
  "response": {
    "returnvalue": {
      "booking_id": "#PA-00002",
      "booking_type": "appointment",
      "status": "completed",
      "service_id": "3883482176007032",
      "service_name": "Technical counseling",
      "staff_id": "3883482176007016",
      "staff_name": "Shawn",
      "staff_email": "shawn@zylker.com",
      "workspace_id": "3883482176006010",
      "workspace_name": "Soft skills",
      "customer_name": "Tim McGraw",
      "customer_email": "tim@zylker.com",
      "customer_contact_no": "+919998979695",
      "customer_booking_start_time": "2024-10-18 10:00:00",
      "customer_booking_time_zone": "Asia/Calcutta GMT +05:30",
      "start_time": "18-Oct-2024 10:00:00",
      "time_zone": "Asia/Calcutta",
      "duration": "70 mins",
      "cost": "1500.00",
      "cost_paid": "1500.00",
      "due": "0.0",
      "currency": "INR",
      "booked_on": "17-Oct-2024 16:25:03",
      "summary_url": "https://zylker.zohobookings.com/#/customer/softskills/invoice/WuLKnVtF"
    },
    "status": "success"
  }
}
```

Failure:

| Cause | Message |
|-------|---------|
| Invalid booking ID | Invalid appointment id |
