# Visitor Session - Get

Retrieves a value stored during a visitor session in Zoho Sales IQ. Used by Zobots to access dynamic data throughout a chat session.

**Required scope:** `SalesIQ.portals.ALL`, `SalesIQ.visitors.ALL`, `SalesIQ.visitors.READ`, `SalesIQ.visitors.UPDATE`

## Syntax

```
<response> = zoho.salesiq.visitorsession.get(<portal_name>, <key>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Response returned by Zoho Sales IQ representing the stored data. |
| `<portal_name>` | TEXT | Name of the Zoho Sales IQ portal. |
| `<key>` | TEXT | Key name used in `zoho.salesiq.visitorsession.set` to store the value to be fetched. |
| `<connection>` | TEXT | Link name of the Zoho Sales IQ connection. |

## Example 1: Fetch a session value

```
response = zoho.salesiq.visitorsession.get("zylker_portal", "name", "salesiq_connection");
```

## Example 2: Send email to the fetched visitor address

```
visitor_email = zoho.salesiq.visitorsession.get("zylker_portal", "email", "salesiq_connection").get("data").get("email");
visitor_name = zoho.salesiq.visitorsession.get("zylker_portal", "name", "salesiq_connection").get("data").get("name");

sendmail
[
    from: zoho.adminuserid
    to: visitor_email
    subject: "Help resources"
    message: "Hello, " + visitor_name + ". Please find the help resources in the attachments."
    attachments: file: help_resource
];
```

## Response

Success:
```json
{
  "object": "session",
  "url": "/api/v2/zylker_portal/visitorsessions",
  "data": {
    "name": "John Smith"
  }
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid portal name | `{"error": {"code": 1005, "message": "Invalid portal or wrong screenname"}}` |
