# Send SMS — Hoiio

Sends an SMS message via a Hoiio account using Deluge. Applicable to Zoho Creator only.

## Syntax

```
<variable> = hoiio.sms.send(<hoiio_connection>, <to_number>, <message>);
```

All parameters are mandatory.

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Holds the response returned by Hoiio. |
| `<hoiio_connection>` | TEXT | Hoiio connection name. |
| `<to_number>` | TEXT | Recipient phone number in the format `+<country_code><phone_number>`. |
| `<message>` | TEXT | Content of the SMS message. |

## Example

```deluge
response = hoiio.sms.send("Hoiio", "+919876543210", "Thank you for subscribing");
```

## Response

Success:
```json
{"status": "Success"}
```
