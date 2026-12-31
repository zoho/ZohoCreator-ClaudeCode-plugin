# Send SMS — Twilio

Sends an SMS message via a Twilio account using Deluge. Applicable to Zoho Creator only.

## Syntax

```
<variable> = twilio.sms.send(<twilio_connection>, <to_number>, <message>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Twilio. |
| `<twilio_connection>` | TEXT | Twilio connection name. |
| `<to_number>` | TEXT | Recipient phone number in the format `+<country_code><phone_number>`. |
| `<message>` | TEXT | Content of the SMS message. |

## Example

```deluge
response = twilio.sms.send("Twilio", "+919876543210", "Thank you for subscribing");
```

## Response

Success:
```json
{"status": "Success"}
```
