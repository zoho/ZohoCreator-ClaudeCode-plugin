# Send SMS

The `sendSms` Deluge task sends an SMS using a connected SMS gateway service (Clickatell, Twilio) to specified recipients. Supported in all Zoho services except Zoho Creator (use Deluge's SMS integrations for Creator).

## Syntax

```
sendSms
[
  to: <phone_number>
  message: <message>
  connection: <connection_link_name>
];
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<to>` | TEXT / LIST | Phone number(s) of the receiver(s). Format: **+<country_code><phone_number>**. Optional with Clickatell, mandatory with Twilio. For Twilio, "My Twilio phone number" from your Twilio account must be supplied. |
| `<message>` | TEXT | Content of the message. Maximum length: 160 characters for Clickatell, 1600 characters for Twilio. |
| `<connection_link_name>` | TEXT | Link name of the SMS gateway connection. Supported services: Clickatell, Twilio. |

## Examples

### Send an SMS using Clickatell connection

```
sendSms
[
  to: +9199XXXXXXXX
  message: "Thanks for attending the event. Hope you found it useful."
  connection: "clickatell_connection"
];
```

### Send an SMS to multiple users using Twilio connection

```
recipients = Collection();
recipients.insert("+9199XXXXXXXX");
recipients.insert("+9188XXXXXXXX");

sendSms
[
  from: +9199XXXXXXXX
  to: recipients
  message: "Hello"
  connection: "twilio"
];
```
