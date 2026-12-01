# Send Push Notifications using Deluge

The `zoho.pushNotification` task sends notifications to specified users in Zoho Creator. Notifications can be triggered by events such as adding a new record and are viewable in the "Notifications" tab of the Zoho Creator app.

## Syntax

```
<variable> = zoho.pushNotification(<emailID>, <title>, <message>, <reportLinkName>, <recordID>);
```

| Parameter | Data type | Description |
|-----------|-----------|-------------|
| `<variable>` | KEY-VALUE | Variable to hold the response returned by the task. |
| `<emailID>` | TEXT or LIST | Email address(es) of the Zoho Creator account(s) to receive the notification. |
| `<title>` | TEXT | Title of the notification. Maximum 200 characters; excess characters will be trimmed. |
| `<message>` | TEXT | Content of the notification. Maximum 250 characters; excess characters will be trimmed. |
| `<reportLinkName>` | TEXT | Link name of the report containing the target record. |
| `<recordID>` | NUMBER | ID of the record to display when the notification is opened. |

## Example

```
responseMessage = zoho.pushNotification({"tony@zylker.com", "john@zylker.com"}, "New feedback received", "Click to view the record", "All_Feedback_Report", input.ID);
```

## Response Format

```json
{
  "status": "success"
}
```
