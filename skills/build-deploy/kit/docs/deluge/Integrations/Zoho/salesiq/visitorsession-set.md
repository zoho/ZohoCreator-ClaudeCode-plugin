# Visitor Session - Set

Temporarily stores key-value pairs during a visitor chat session in Zoho Sales IQ. Values remain available for the duration of the session.

**Required scope:** `SalesIQ.portals.ALL`, `SalesIQ.visitors.ALL`, `SalesIQ.visitors.READ`, `SalesIQ.visitors.UPDATE`

## Syntax

```
<response> = zoho.salesiq.visitorsession.set(<portal_name>, <session_data>, <connection>);
```

All parameters are mandatory.

| Parameter | Data Type | Description |
|-----------|-----------|-------------|
| `<response>` | KEY-VALUE | Response returned by Zoho Sales IQ representing the stored data. |
| `<portal_name>` | TEXT | Name of the Zoho Sales IQ portal. |
| `<session_data>` | KEY-VALUE | Key-value pairs to store for the session. Keys can be retrieved later using `zoho.salesiq.visitorsession.get`. |
| `<connection>` | TEXT | Link name of the Zoho Sales IQ connection. |

## Example 1: Store a static value

```
response = zoho.salesiq.visitorsession.set("zylker_portal", {"size": "M"}, "salesiq_connection");
```

## Example 2: Store a dynamic value from visitor input

```
visitor_email = answers.get("email").get("text");
response = zoho.salesiq.visitorsession.set("zylker_portal", {"visitorEmail": visitor_email}, "salesiq_connection");
```

## Response

Success:
```json
{
  "object": "session",
  "url": "/api/v2/zylker_portal/visitorsessions",
  "data": {
    "size": "M"
  }
}
```
Failure:
| Cause | Response |
|-------|----------|
| Invalid portal name | `{"error": {"code": 1005, "message": "Invalid portal or wrong screenname"}}` |
