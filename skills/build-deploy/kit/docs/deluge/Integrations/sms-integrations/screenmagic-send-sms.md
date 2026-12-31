# Send SMS — SMS-Magic

Sends an SMS message via an SMS-Magic account using Deluge. Applicable to Zoho Creator only.

## Syntax

```
<variable> = smsmagic.sms.send(<smsmagic_connection>, <to_number>, <message>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by SMS-Magic. |
| `<smsmagic_connection>` | TEXT | SMS-Magic connection name. |
| `<to_number>` | TEXT | Recipient phone number in the format `+<country_code><phone_number>`. |
| `<message>` | TEXT | Content of the SMS message. |

## Example

```deluge
response = smsmagic.sms.send("Smsmagic", "+919876543210", "Thank you for subscribing");
```

## Response

Success:
```json
{"status": "Success"}
```
