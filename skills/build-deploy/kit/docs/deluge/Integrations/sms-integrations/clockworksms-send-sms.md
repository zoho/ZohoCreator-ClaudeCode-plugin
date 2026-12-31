# Send SMS — ClockworkSMS

Sends an SMS message via a ClockworkSMS account using Deluge. Applicable to Zoho Creator only.

## Syntax

```
<variable> = clockworksms.sms.send(<clockworksms_connection>, <to_number>, <message>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by ClockworkSMS. |
| `<clockworksms_connection>` | TEXT | ClockworkSMS connection name. |
| `<to_number>` | TEXT | Recipient phone number in the format `+<country_code><phone_number>`. |
| `<message>` | TEXT | Content of the SMS message. |

## Example

```deluge
response = clockworksms.sms.send("Clockworksms", "+919876543210", "Thank you for subscribing");
```

## Response

Success:
```json
{"status": "Success"}
```
