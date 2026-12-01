# Create Appointment

Books an appointment in Zoho Bookings for a specified service, customer, and staff member or resource.

## Syntax

```
<response> = zoho.bookings.createAppointment(<service_id>, <appointment_date_time>, <customer_details>, <staff_id_or_resource_id>, <time_zone>, <is_staff>, <connection>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Holds the response returned by Zoho Bookings with details of the booked appointment. |
| `<service_id>` | NUMBER | ID of the service being booked. |
| `<appointment_date_time>` | TEXT | Appointment date and time. |
| `<customer_details>` | KEY-VALUE | Customer details map. See keys below. |
| `<staff_id_or_resource_id>` | NUMBER | ID of the staff member or resource being booked. |
| `<time_zone>` | TEXT | Time zone in which the appointment time is specified. |
| `<is_staff>` | BOOLEAN | `true` if the ID belongs to a staff member, `false` if it belongs to a resource. |
| `<connection>` | TEXT | OAuth connection name for Zoho Bookings. |

### customer_details keys

| Key | Data type | Mandatory | Description |
|-----|-----------|-----------|-------------|
| `name` | TEXT | Yes | Customer name. |
| `email` | TEXT | Yes | Customer email. |
| `phone_number` | TEXT | Yes | Customer phone number. |

## Example

```deluge
customer_details = {"name": "Laura", "email": "laura@zylker.com", "phone_number": "9999999999"};
response = zoho.bookings.createAppointment(3883482176007032, '18-Oct-2024 12:15:00', customer_details, 3883482176007008, "Asia/Calcutta", true, "bookings_oauth_connection");
```

## Response

Success:
```json
{
  "response": {
    "returnvalue": {
      "booking_id": "#PA-00003",
      "booking_type": "appointment",
      "status": "upcoming",
      "service_id": "3883482176007032",
      "service_name": "Technical counseling",
      "staff_id": "3883482176007008",
      "staff_name": "Hailee",
      "staff_email": "hailee@zylker.com",
      "workspace_id": "3883482176006010",
      "workspace_name": "Soft skills",
      "customer_name": "Laura",
      "customer_email": "laura@zylker.com",
      "customer_contact_no": "9999999999",
      "customer_more_info": {},
      "customer_booking_start_time": "2024-10-18 12:15:00",
      "customer_booking_time_zone": "Asia/Calcutta",
      "start_time": "18-Oct-2024 12:15:00",
      "time_zone": "Asia/Calcutta",
      "duration": "60 mins",
      "cost": "1500.00",
      "cost_paid": "0.00",
      "due": "1500.0",
      "currency": "INR",
      "booked_on": "2024-10-18 06:33:37",
      "summary_url": "https://zylker.zohobookings.com/#/customer/paperrings/invoice/joqc9ZadUNhP7fGErju"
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
| Requested time unavailable | slot not available |
| Missing mandatory customer field | customer phone_number is mandatory |
